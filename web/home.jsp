<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.User"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Home - Fruit Shop</title>
        <style>
            body{font-family:Arial,Helvetica,sans-serif;background:#f4f6fb;margin:0;padding:40px}
            .container{max-width:900px;margin:0 auto;background:#fff;padding:24px;border-radius:8px;box-shadow:0 6px 20px rgba(0,0,0,.06)}
            .btn{background:#007bff;color:#fff;padding:8px 12px;border-radius:6px;text-decoration:none}
        </style>
    </head>
    <body>
        <div class="container">
            <%
                User u = (User) session.getAttribute("currentUser");
                if (u == null) {
                    response.sendRedirect("login");
                    return;
                }
            %>
            <h1>Chào mừng, <%= u.getFullName() != null ? u.getFullName() : u.getUsername() %>!</h1>
            <p>Bạn đã đăng nhập thành công vào hệ thống Fruit Shop.</p>
            <p>Email: <strong><%= u.getEmail() %></strong></p>
            <p>Loại tài khoản: <strong><%= u.isStaff() ? "Staff" : "Customer" %></strong></p>
            <p>
                <a class="btn" href="login?logout=true">Đăng xuất</a>
            </p>
        </div>
    </body>
</html>
