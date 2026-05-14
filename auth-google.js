function handleGoogleResponse(response) {
    let base64Url = response.credential.split('.')[1];
    let base64 = base64Url.replace(/-/g, '+').replace(/_/g, '/');
    let jsonPayload = decodeURIComponent(window.atob(base64).split('').map(function(c) {
        return '%' + ('00' + c.charCodeAt(0).toString(16)).slice(-2);
    }).join(''));
    let payload = JSON.parse(jsonPayload);

    // GỬI DỮ LIỆU XUỐNG DATABASE ĐỂ LƯU
    fetch('http://localhost:3000/api/social-login', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
            username: payload.name, 
            email: payload.email,
            platform: "Google"
        })
    })
    .then(res => res.json())
      .then(data => {
          if (data.error) {
              // Sửa lại: Dùng payload.email vì bạn đã khai báo let payload ở dòng 7
              const userEmail = payload.email; 

              if (confirm(data.error + "\n\nBạn có muốn chuyển đến trang Gửi Khiếu Nại không?")) {
                  window.location.href = `support.html?email=${encodeURIComponent(userEmail)}`;
              }
              return;
          }
          // Luồng thành công...
          localStorage.setItem('health_user', JSON.stringify(data.user));
          location.reload();
      })
      .catch(err => console.error("Lỗi:", err));
}

function initGoogle() {
    google.accounts.id.initialize({
        client_id: "748256481735-t7a8otm2olpeh9b1jmsnfsqrdhsp3aed.apps.googleusercontent.com",
        callback: handleGoogleResponse
    });
}

function loginWithGoogle() {
    google.accounts.id.prompt();
}