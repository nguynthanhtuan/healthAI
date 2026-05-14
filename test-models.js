const { GoogleGenerativeAI } = require("@google/generative-ai");
const genAI = new GoogleGenerativeAI("DÁN_API_KEY_CỦA_BẠN");

async function listModels() {
    try {
        // Sử dụng phiên bản ổn định nhất
        const model = genAI.getGenerativeModel({ model: "gemini-1.5-flash" });
        // Đoạn này thường dùng để kiểm tra quyền hạn và các model khả dụng
        console.log("Đang kiểm tra kết nối...");
        // Nếu không list được, hãy thử đổi tên model trực tiếp trong server.js
    } catch (e) {
        console.error(e);
    }
}
listModels();