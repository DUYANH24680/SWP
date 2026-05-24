<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.User"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Welcome</title>
        <style>
            body { font-family: Arial, sans-serif; background: #f4f4f4; }
            .container { max-width: 640px; margin: 72px auto; padding: 24px; background: #fff; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,.12); }
            .btn { display: inline-block; margin-top: 16px; padding: 10px 16px; background:#007bff; color:#fff; text-decoration:none; border-radius:4px; }
            .btn:hover { background:#0056b3; }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>Chào mừng</h1>
            <%
                User user = (User) session.getAttribute("currentUser");
                String fullName = user != null ? user.getFullName() : "Khách";
            %>
            <p>Xin chào, <strong><%= fullName %></strong>!</p>
            <p>Bạn đã đăng nhập thành công vào hệ thống.</p>
            <a class="btn" href="login?logout=true">Đăng xuất</a>
        </div>
    </body>
</html>
