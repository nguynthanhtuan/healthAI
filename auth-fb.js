window.fbAsyncInit = function() {
    FB.init({
        appId      : '954096693836008', 
        cookie     : true,
        xfbml      : true,
        version    : 'v18.0'
    });
};

function loginWithFB() {
    FB.login(function(response) {
        if (response.status === 'connected') {
            FB.api('/me', {fields: 'name,email'}, function(res) {
                // PHẢI GỬI XUỐNG SERVER ĐỂ LẤY ID THẬT
                fetch('http://localhost:3000/api/social-login', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({
                        username: res.name, 
                        email: res.email || `${res.id}@fb.com`,
                        platform: "Facebook"
                    })
                })
                .then(apiRes => apiRes.json())
      .then(data => {
          if (data.error) {
              // Với FB, email nằm trong biến res (dòng 13)
              const userEmail = res.email || `${res.id}@fb.com`; 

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
            });
        }
    }, 
    {scope: 'public_profile,email'});
}