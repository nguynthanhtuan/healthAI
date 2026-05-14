const express = require('express'); 
const mysql = require('mysql2');
const cors = require('cors');
const axios = require('axios');
const bcrypt = require('bcryptjs');
require('dotenv').config();

const app = express(); 


app.use(cors());
app.use(express.json({ limit: '50mb' })); 
app.use(express.urlencoded({ limit: '50mb', extended: true }));
app.use(express.static('public'));

// 1. Lấy Class PayOS 
const { PayOS } = require("@payos/node");


const payos = new PayOS({
    clientId: "58f936a6-cd04-4880-a584-f7db22ef64a6",
    apiKey: "e8d806d1-6169-4d8d-b22a-1882ca66c3eb",
    checksumKey: "8660d5b4b7a39afb3840df1f06ab5ce189c68546554622d01ff70f6416bd47ae"
});

const db = mysql.createPool({
    host: 'localhost',
    user: 'root',
    password: '',
    database: 'health_app',
    waitForConnections: true,
    connectionLimit: 10
});

// Kiểm tra kết nối DB
db.getConnection((err, conn) => {
    if (err) console.error("❌ Lỗi kết nối MySQL:", err.message);
    else {
        console.log("✅ Đã kết nối MySQL thành công!");
        conn.release();
    }
});

// =====================
// API XÁC THỰC (AUTH)
// =====================

app.post('/api/register', async (req, res) => {
    const { username, email, password, full_name } = req.body;
    try {
        const hashedPassword = await bcrypt.hash(password, 10);
        const query = 'INSERT INTO users (username, email, password, full_name) VALUES (?, ?, ?, ?)';
        db.query(query, [username, email, hashedPassword, full_name], (err) => {
            if (err) {
                if (err.code === 'ER_DUP_ENTRY') return res.status(400).json({ error: "Username hoặc Email đã tồn tại!" });
                return res.status(500).json({ error: err.message });
            }
            res.json({ message: "Đăng ký thành công!" });
        });
    } catch (e) { res.status(500).json({ error: e.message }); }
});

app.post('/api/login', (req, res) => {
    const { identifier, password } = req.body;
    const query = 'SELECT * FROM users WHERE username = ? OR email = ?';
    db.query(query, [identifier, identifier], async (err, results) => {
        if (err || results.length === 0) return res.status(401).json({ error: "Không tìm thấy tài khoản!" });
        const isMatch = await bcrypt.compare(password, results[0].password);
        if (!isMatch) return res.status(401).json({ error: "Mật khẩu không chính xác!" });
        if (results[0].status === 'banned') return res.status(403).json({ error: "Tài khoản của bạn đã bị khóa!" });
        const { id, full_name, username, tier } = results[0];
        res.json({ message: "Đăng nhập thành công", user: { id, full_name, username, tier } });
    });
});

app.post('/api/social-login', (req, res) => {
    const { username, email, platform } = req.body;
    const checkQuery = "SELECT * FROM users WHERE email = ?";
    db.query(checkQuery, [email], (err, results) => {
        if (err) return res.status(500).json({ error: err.message });
        if (results.length > 0) {
            if (results[0].status === 'banned') {
            return res.status(403).json({ error: "Tài khoản của bạn đã bị khóa! Không thể đăng nhập." });
            }
            res.json({ message: "Đăng nhập thành công", user: results[0] });
        } else {
            const insertQuery = "INSERT INTO users (username, email, password, full_name) VALUES (?, ?, 'social_login', ?)";
            db.query(insertQuery, [email, email, username], (err, result) => {
                if (err) return res.status(500).json({ error: err.message });
                res.json({ 
                    message: "Tạo tài khoản thành công", 
                    user: { id: result.insertId, username: email, full_name: username, tier: "Free" } 
                });
            });
        }
    });
});

// =====================
// API LỊCH SỬ (SESSION-BASED)
// =====================
// API LƯU LỊCH SỬ CHAT MỚI VÀO DATABASE
app.post('/api/history', (req, res) => {
    // 1. SỬA Ở ĐÂY: Nhận thêm biến image_data
    const { user_id, symptoms, disease_name, advice, severity, medication, session_id, image_data } = req.body;

    const currentSessionId = session_id || 'sess_' + Date.now();

    // 2. SỬA Ở ĐÂY: Thêm cột image_data vào lệnh INSERT
    const query = `
        INSERT INTO diagnosis_history 
        (user_id, session_id, symptoms, disease_name, advice, severity, medication, image_data) 
        VALUES (?, ?, ?, ?, ?, ?, ?, ?)
    `;

    db.query(query, [user_id, currentSessionId, symptoms, disease_name, advice, severity, medication, image_data], (err, result) => {
        if (err) {
            console.error("Lỗi lưu lịch sử:", err);
            return res.status(500).json({ error: "Không thể lưu lịch sử chat" });
        }
        res.json({ message: "Đã lưu lịch sử", session_id: currentSessionId });
    });
});

// 2. Lấy danh sách Session (Ưu tiên Pinned)
app.get('/api/history/:userId', (req, res) => {
    const query = `
        SELECT session_id, 
               MAX(disease_name) as title, 
               MAX(created_at) as last_time, 
               MAX(is_pinned) as is_pinned 
        FROM diagnosis_history 
        WHERE user_id = ? 
        GROUP BY session_id 
        ORDER BY is_pinned DESC, last_time DESC`; 
    db.query(query, [req.params.userId], (err, results) => {
        if (err) return res.status(500).json({ error: err.message });
        res.json(results);
    });
});

// 3. Lấy chi tiết Session
app.get('/api/history/session/:sessionId', (req, res) => {
    const sessionId = req.params.sessionId;
    if (sessionId === 'null') return res.json([]);

    const query = 'SELECT * FROM diagnosis_history WHERE session_id = ? ORDER BY created_at ASC';
    db.query(query, [sessionId], (err, results) => {
        if (err) return res.status(500).json({ error: err.message });
        res.json(results);
    });
});

// 4. Xóa toàn bộ Session
app.delete('/api/history/session/:sessionId', (req, res) => {
    db.query('DELETE FROM diagnosis_history WHERE session_id = ?', [req.params.sessionId], (err) => {
        if (err) return res.status(500).json({ error: err.message });
        res.json({ message: "Đã xóa đoạn hội thoại" });
    });
});

// 5. Ghim/Bỏ ghim Session
app.post('/api/history/pin/:sessionId', (req, res) => {
    const { is_pinned } = req.body;
    db.query('UPDATE diagnosis_history SET is_pinned = ? WHERE session_id = ?', [is_pinned, req.params.sessionId], (err) => {
        if (err) return res.status(500).json({ error: err.message });
        res.json({ message: is_pinned ? "Đã ghim" : "Đã bỏ ghim" });
    });
});

// =====================
// API CHẨN ĐOÁN (AI)
// =====================

// API Nâng cấp gói tài khoản
app.put('/api/user/upgrade', (req, res) => {
    const { user_id, tier } = req.body;
    const query = "UPDATE users SET tier = ? WHERE id = ?";
    
    db.query(query, [tier, user_id], (err) => {
        if (err) return res.status(500).json({ error: err.message });
        res.json({ message: "Nâng cấp thành công!" });
    });
});
// API Cập nhật thông tin người dùng
app.put('/api/user/:id', (req, res) => {
    const { full_name } = req.body;
    db.query('UPDATE users SET full_name = ? WHERE id = ?', [full_name, req.params.id], (err) => {
        if (err) return res.status(500).json({ error: err.message });
        res.json({ message: "Đã cập nhật thông tin!" });
    });
});


// A. API TẠO LINK THANH TOÁN (Dùng VietQR/Ngân hàng/MoMo)
app.post('/api/payment/create-link', async (req, res) => {
    const { user_id, tier, amount } = req.body;
    
    // orderCode phải là số duy nhất và không quá ngắn
    const orderCode = Number(String(Date.now()).slice(-9)); 

    const body = {
        orderCode: orderCode,
        amount: amount,
        description: `Thanh toan goi ${tier}`, 
        items: [{ name: `Gói ${tier}`, quantity: 1, price: amount }],
        returnUrl: `http://localhost:5500/app.html?status=success`,
        cancelUrl: `http://localhost:5500/app.html?status=cancel`,
    };

    try {
        
        const paymentLink = await payos.paymentRequests.create(body);
        
        // Lưu orderCode vào DB để khi Webhook gọi về thì biết của User nào
        db.query("UPDATE users SET last_order_code = ? WHERE id = ?", [orderCode, user_id]);
        
        res.json({ checkoutUrl: paymentLink.checkoutUrl });
    } catch (error) {
        console.error("PayOS Error Details:", error);
        res.status(500).json({ error: error.message || "Lỗi kết nối PayOS" });
    }
});

// B. WEBHOOK XỬ LÝ TỰ ĐỘNG (PayOS gọi về đây khi khách chuyển tiền xong)
app.post('/api/payment/webhook', async (req, res) => {
    const webhookData = req.body;
    console.log("Dữ liệu Webhook nhận được:", webhookData);

    if (webhookData.success && webhookData.data.description.includes("Thanh toan goi")) {
        const orderCode = webhookData.data.orderCode;
        // Lấy chữ cuối cùng trong description (Pro hoặc Premium)
        const parts = webhookData.data.description.split(" ");
        const tier = parts[parts.length - 1]; 

        const query = "UPDATE users SET tier = ? WHERE last_order_code = ?";
        db.query(query, [tier, orderCode], (err) => {
            if (!err) {
                console.log(`[NASANI-SYSTEM] Đã nâng cấp tự động: Order ${orderCode} -> Gói ${tier}`);
            }
        });
    }
    res.json({ message: "OK" });
});
// =====================
// API HỒ SƠ Y TẾ CÁ NHÂN
// =====================
app.get('/api/medical-profile/:userId', (req, res) => {
    db.query('SELECT * FROM medical_profiles WHERE user_id = ?', [req.params.userId], (err, results) => {
        if (err) return res.status(500).json({ error: err.message });
        res.json(results[0] || {}); // Trả về thông tin nếu có, chưa có thì trả về rỗng
    });
});

app.post('/api/medical-profile', (req, res) => {
    const { user_id, blood_type, height, weight, allergies, medical_history } = req.body;
    const query = `
        INSERT INTO medical_profiles (user_id, blood_type, height, weight, allergies, medical_history) 
        VALUES (?, ?, ?, ?, ?, ?) 
        ON DUPLICATE KEY UPDATE 
        blood_type=VALUES(blood_type), height=VALUES(height), weight=VALUES(weight), 
        allergies=VALUES(allergies), medical_history=VALUES(medical_history)
    `;
    db.query(query, [user_id, blood_type, height, weight, allergies, medical_history], (err) => {
        if (err) return res.status(500).json({ error: err.message });
        res.json({ message: "Đã lưu hồ sơ y tế thành công!" });
    });
});
// =====================
// API CHẨN ĐOÁN THÔNG MINH (CÓ TRÍ NHỚ + HỒ SƠ Y TẾ)
// =====================
app.post('/api/diagnose-ai', (req, res) => {
    // NHẬN THÊM medical_profile TỪ FRONTEND
    const { chatHistory, user_id, image_data, medical_profile } = req.body; 
    if (!user_id) return res.status(400).json({ error: "Yêu cầu đăng nhập" });

    db.query('SELECT tier, image_count_today, last_upload_date FROM users WHERE id = ?', [user_id], (err, userResults) => {
        if (err || userResults.length === 0) return res.status(500).json({ error: "Lỗi hệ thống" });
        
        const user = userResults[0];
        const userTier = user.tier || 'Free';
        const today = new Date().toISOString().split('T')[0];

        if (image_data) {
            if (userTier === 'Free') return res.status(403).json({ limitReached: true, message: "Gói Free không hỗ trợ đọc ảnh. Vui lòng nâng cấp!" });
            
            let currentCount = user.image_count_today || 0;
            const lastDate = user.last_upload_date ? new Date(user.last_upload_date).toISOString().split('T')[0] : null;
            if (lastDate !== today) currentCount = 0; 

            if (userTier === 'Pro') {
                if (currentCount >= 10) return res.status(403).json({ limitReached: true, message: "Gói PRO đã hết 10 lượt gửi ảnh hôm nay. Hãy nâng cấp PREMIUM!" });
                db.query('UPDATE users SET image_count_today = ?, last_upload_date = ? WHERE id = ?', [currentCount + 1, today, user_id]);
            }
            // TRUYỀN THÊM medical_profile VÀO HÀM AI
            callAI(chatHistory, image_data, res, medical_profile); 
        } else {
            if (userTier === 'Free') {
                db.query('SELECT COUNT(*) as count FROM diagnosis_history WHERE user_id = ?', [user_id], (err, countResults) => {
                    if (countResults[0].count >= 3) return res.status(403).json({ limitReached: true, message: "Bạn đã hết 3 lượt hỏi miễn phí." });
                    callAI(chatHistory, null, res, medical_profile);
                });
            } else {
                callAI(chatHistory, null, res, medical_profile);
            }
        }
    });
});

// HÀM GỌI AI THÔNG MINH (Đã nâng cấp văn phong trò chuyện tự nhiên)
async function callAI(chatHistory, image_data, res, medical_profile) {
    try {
        // CẬP NHẬT SYSTEM PROMPT: Dạy AI cách nói chuyện có cảm xúc
        let systemPrompt = `Bạn là một bác sĩ AI thân thiện, am hiểu và thấu cảm. 
        Tuyệt đối không trả lời máy móc. Hãy trò chuyện với người bệnh như một người bác sĩ đang tâm sự với bệnh nhân của mình.
        
        NGUYÊN TẮC:
        1. Xưng hô: Dùng "Tôi" và "Bạn" để tạo sự gần gũi.
        2. Cách nói chuyện: Bắt đầu bằng sự đồng cảm với triệu chứng của họ. Sau đó phân tích nhẹ nhàng nguyên nhân và đưa ra lời khuyên thực tế.
        3. Nếu thông tin chưa rõ: Hãy chủ động đặt câu hỏi ngược lại một cách ân cần để họ kể thêm.
        4. BẮT BUỘC TRẢ VỀ ĐỊNH DẠNG JSON DUY NHẤT như sau (Toàn bộ lời tâm sự hãy nhét hết vào trường "advice"):
        
        {
            "name": "Tên bệnh (ngắn gọn, ví dụ: Rối loạn giấc ngủ, hoặc Để trống nếu chưa rõ)",
            "severity": "Thấp/Trung bình/Cao",
            "advice": "Viết toàn bộ nội dung trò chuyện tự nhiên, lời khuyên và phân tích vào đây. Hãy viết dài, chia đoạn rõ ràng như một tin nhắn chat thực thụ.",
            "medication": "Thuốc gợi ý (ngắn gọn, nếu có)"
        }`;
        
        // KIỂM TRA HỒ SƠ Y TẾ
        if (medical_profile && (medical_profile.allergies || medical_profile.medical_history)) {
            systemPrompt += `\nLƯU Ý QUAN TRỌNG VỀ BỆNH NHÂN NÀY:
            - Tiền sử: ${medical_profile.medical_history || 'Không'}
            - Dị ứng: ${medical_profile.allergies || 'Không'}
            TUYỆT ĐỐI KHÔNG gợi ý thuốc mà họ bị dị ứng. BẠN KHÔNG CÓ GPS, không được hỏi vị trí của người bệnh.`;
        }
        
        let messages = [{ role: "system", content: systemPrompt }];
        
        if (chatHistory && chatHistory.length > 0) {
            messages = messages.concat(chatHistory);
        }

        if (image_data) {
            let lastIdx = messages.length - 1;
            if (messages[lastIdx].role === 'user') {
                let originalText = messages[lastIdx].content;
                messages[lastIdx].content = [
                    { type: "text", text: originalText },
                    { type: "image_url", image_url: { url: image_data } }
                ];
            }
        }

        const response = await axios.post("https://openrouter.ai/api/v1/chat/completions", {
            model: "openai/gpt-4o-mini",
            messages: messages,
            response_format: { type: "json_object" } // Ép JSON
        }, {
            headers: { 
                "Authorization": `Bearer ${process.env.OPENROUTER_API_KEY}`,
                "Content-Type": "application/json"
            }
        });

        let content = response.data.choices[0].message.content;
        
        // LỚP BẢO VỆ CẮT GỌT CHUỖI JSON
        let firstBrace = content.indexOf('{');
        let lastBrace = content.lastIndexOf('}');
        
        if (firstBrace !== -1 && lastBrace !== -1) {
            let jsonString = content.substring(firstBrace, lastBrace + 1);
            res.json(JSON.parse(jsonString));
        } else {
            throw new Error("AI không trả về định dạng JSON hợp lệ.");
        }
        
    } catch (e) { 
        console.error("LỖI AI:", e.response ? e.response.data : e.message);
        res.status(500).json({ error: "Hệ thống AI đang bận, vui lòng thử lại!" }); 
    }
}
// ==========================================
// API DÀNH CHO TRANG QUẢN TRỊ (ADMIN PANEL)
// ==========================================

// 1. API Lấy Thống kê tổng quan
app.get('/api/admin/stats', (req, res) => {
    // Lưu ý: Tên bảng 'users' và 'history' có thể cần đổi lại cho khớp với database MySQL của bạn
    const queryUsers = "SELECT COUNT(*) AS totalUsers FROM users";
    const queryChats = "SELECT COUNT(*) AS totalChats FROM diagnosis_history"; 

    db.query(queryUsers, (err1, result1) => {
        if (err1) return res.status(500).json({ error: "Lỗi đếm user" });
        
        db.query(queryChats, (err2, result2) => {
            if (err2) return res.status(500).json({ error: "Lỗi đếm chat" });
            
            res.json({
                totalUsers: result1[0].totalUsers,
                totalChats: result2[0].totalChats,
                revenue: "2,000,000đ" // Giả lập doanh thu tạm thời
            });
        });
    });
});

// 2. API Lấy danh sách Người dùng
app.get('/api/admin/users', (req, res) => {
    // Đã đổi thành full_name và bỏ cột status
    const query = "SELECT id, full_name, email, tier, status FROM users ORDER BY id DESC";
    
    db.query(query, (err, results) => {
        if (err) {
            console.error("Lỗi DB:", err);
            return res.status(500).json({ error: "Lỗi tải danh sách" });
        }
        res.json(results);
    });
});
// API Cập nhật trạng thái người dùng (Khóa / Mở khóa)
app.put('/api/admin/users/:id/status', (req, res) => {
    const userId = req.params.id;
    const newStatus = req.body.status; // Nhận giá trị 'active' hoặc 'banned'
    
    const query = "UPDATE users SET status = ? WHERE id = ?";
    db.query(query, [newStatus, userId], (err, result) => {
        if (err) return res.status(500).json({ error: "Lỗi cập nhật DB" });
        res.json({ message: "Cập nhật thành công" });
    });
});

// API Kiểm tra trạng thái khóa tài khoản bằng Email 
app.post('/api/user/check-status', (req, res) => {
    const userEmail = req.body.email;
    if (!userEmail) return res.status(400).json({ error: "Thiếu email" });

    const query = "SELECT status FROM users WHERE email = ?";
    db.query(query, [userEmail], (err, results) => {
        if (err) return res.status(500).json({ error: "Lỗi DB" });
        
        if (results.length > 0) {
            res.json({ status: results[0].status });
        } else {
            // Nếu không tìm thấy email trong DB luôn thì báo lỗi
            res.status(404).json({ error: "Không tìm thấy user" });
        }
    });
});
// ==========================================
// API CHĂM SÓC KHÁCH HÀNG (TICKET SYSTEM)
// ==========================================

// 1. Khách hàng gửi yêu cầu (Không cần đăng nhập)
app.post('/api/support', (req, res) => {
    const { email, issue_type, description } = req.body;
    if (!email || !description) return res.status(400).json({ error: "Vui lòng điền đủ thông tin!" });

    const query = "INSERT INTO support_tickets (email, issue_type, description) VALUES (?, ?, ?)";
    db.query(query, [email, issue_type, description], (err, result) => {
        if (err) return res.status(500).json({ error: "Lỗi lưu khiếu nại" });
        res.json({ message: "Đã gửi yêu cầu thành công! Quản trị viên sẽ sớm xử lý." });
    });
});

// 2. Admin lấy danh sách yêu cầu
app.get('/api/admin/tickets', (req, res) => {
    const query = "SELECT * FROM support_tickets ORDER BY id DESC";
    db.query(query, (err, results) => {
        if (err) return res.status(500).json({ error: "Lỗi tải danh sách" });
        res.json(results);
    });
});

// 3. Admin đánh dấu đơn đã giải quyết xong
app.put('/api/admin/tickets/:id/resolve', (req, res) => {
    const query = "UPDATE support_tickets SET status = 'resolved' WHERE id = ?";
    db.query(query, [req.params.id], (err, result) => {
        if (err) return res.status(500).json({ error: "Lỗi cập nhật" });
        res.json({ message: "Đã xử lý xong" });
    });
});
// API cập nhật gói dịch vụ (Tier) cho người dùng
app.put('/api/admin/users/:id/tier', (req, res) => {
    const userId = req.params.id;
    const { tier } = req.body; // Server lấy biến tên là 'tier' từ body

    console.log("Dữ liệu nhận được:", req.body); // Kiểm tra xem tier có giá trị không ở Terminal

    if (!tier) {
        return res.status(400).json({ error: "Dữ liệu gói dịch vụ không hợp lệ!" }); // Đây là dòng gây ra thông báo lỗi của bạn
    }

    const query = "UPDATE users SET tier = ? WHERE id = ?";
    db.query(query, [tier, userId], (err, result) => {
        if (err) return res.status(500).json({ error: "Lỗi MySQL" });
        res.json({ message: "Cập nhật thành công!" });
    });
});
app.get('/api/admin/stats', (req, res) => {
    const qUsers = "SELECT COUNT(*) AS total FROM users";
    const qChats = "SELECT COUNT(*) AS total FROM diagnosis_history";
    const qTiers = "SELECT tier, COUNT(*) as count FROM users GROUP BY tier";

    db.query(qUsers, (err1, r1) => {
        db.query(qChats, (err2, r2) => {
            db.query(qTiers, (err3, r3) => {
                if (err1 || err2 || err3) return res.status(500).send("Lỗi DB");

                const stats = { Free: 0, Pro: 0, Premium: 0 };
                r3.forEach(row => stats[row.tier] = row.count);

                const revenue = (stats.Pro * 99000 + stats.Premium * 199000).toLocaleString('vi-VN') + "đ";

                res.json({
                    totalUsers: r1[0].total,
                    totalChats: r2[0].total,
                    countFree: stats.Free,
                    countPro: stats.Pro,
                    countPremium: stats.Premium,
                    revenue: revenue
                });
            });
        });
    });
});
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`🚀 Server DNC chạy tại http://localhost:${PORT}`));