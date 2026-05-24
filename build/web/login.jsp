<%-- 
    Document   : login
    Created on : May 23, 2026, 12:17:25 AM
    Author     : Doan PC
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width,initial-scale=1" />
        <title>Login</title>
        <style>
            :root{
                --primary:#007bff;
                --muted:#6c757d
            }
            *{
                box-sizing:border-box
            }
            body{
                font-family:Inter,Arial,Helvetica,sans-serif;
                background:linear-gradient(180deg,#eef2ff,#f4f6fb);
                margin:0;
                padding:0;
                display:flex;
                align-items:center;
                justify-content:center;
                min-height:100vh
            }
            .card{
                width:100%;
                max-width:420px;
                background:#fff;
                border-radius:12px;
                padding:28px;
                box-shadow:0 6px 24px rgba(39,54,66,.08)
            }
            .brand{
                display:flex;
                align-items:center;
                gap:12px;
                margin-bottom:12px
            }
            .logo{
                width:44px;
                height:44px;
                background:var(--primary);
                border-radius:8px;
                display:inline-block
            }
            h1{
                font-size:20px;
                margin:0;
                color:#101828
            }
            p.lead{
                margin:6px 0 18px;
                color:var(--muted);
                font-size:14px
            }
            .error{
                background:#fff1f0;
                border:1px solid #f2c0c2;
                color:#9b1c1c;
                padding:10px;
                border-radius:6px;
                margin-bottom:12px
            }
            .form-group{
                margin-bottom:14px
            }
            label{
                display:block;
                font-size:13px;
                color:#344054;
                margin-bottom:6px
            }
            input[type=text],input[type=password]{
                width:100%;
                padding:10px 12px;
                border:1px solid #e6e9ee;
                border-radius:8px;
                font-size:14px
            }
            .controls{
                display:flex;
                align-items:center;
                justify-content:space-between;
                margin-top:6px
            }
            .btn{
                display:inline-block;
                background:var(--primary);
                color:#fff;
                padding:10px 14px;
                border-radius:8px;
                border:0;
                cursor:pointer
            }
            .btn:active{
                transform:translateY(1px)
            }
            .small{
                font-size:13px;
                color:var(--muted)
            }
            .actions{
                display:flex;
                gap:10px;
                align-items:center
            }
            .remember{
                display:flex;
                align-items:center;
                gap:8px
            }
            .toggle-pass{
                background:transparent;
                border:0;
                color:var(--muted);
                cursor:pointer
            }
            @media (max-width:420px){
                .card{
                    margin:16px
                }
            }
        </style>
    </head>
    <body>
        <div class="card">
            <div class="brand">
                <span class="logo"></span>
                <div>
                    <h1>Fruit Shop System</h1>
                    <p class="lead">Đăng nhập để tiếp tục</p>
                </div>
            </div>
            <% String error = (String) request.getAttribute("error");
               if (error != null) { %>
            <div class="error"><%= error %></div>
            <% } %>
            <form id="loginForm" action="login" method="post" novalidate>
                <div class="form-group">
                    <label for="user">Tên đăng nhập hoặc email</label>
                    <input id="user" name="user" type="text" value="<%= request.getParameter("user") != null ? request.getParameter("user") : "" %>" required />
                </div>
                <div class="form-group">
                    <label for="pass">Mật khẩu</label>
                    <div style="display:flex;gap:8px;align-items:center"><input id="pass" name="pass" type="password" required /><button type="button" class="toggle-pass" onclick="togglePassword()">Hiện</button></div>
                </div>
                <div class="controls">
                    <div class="remember">
                        <input id="remember" name="remember" type="checkbox" />
                        <label for="remember" class="small">Ghi nhớ đăng nhập</label>
                    </div>
                    <a href="#" class="small">Quên mật khẩu?</a>
                </div>
                <div style="margin-top:16px;display:flex;justify-content:space-between;align-items:center">
                    <button class="btn" type="submit">Đăng nhập</button>
                    <a href="index.html" class="small" style="color:var(--muted);text-decoration:none">Trang chủ</a>
                </div>
            </form>
        </div>

        <script>
            function togglePassword() {
                var p = document.getElementById('pass');
                var btn = event.currentTarget || this;
                if (p.type === 'password') {
                    p.type = 'text';
                    btn.innerText = 'Ẩn';
                } else {
                    p.type = 'password';
                    btn.innerText = 'Hiện';
                }
            }

            document.getElementById('loginForm').addEventListener('submit', function (e) {
                var user = document.getElementById('user');
                var pass = document.getElementById('pass');
                if (!user.value.trim() || !pass.value.trim()) {
                    e.preventDefault();
                    alert('Vui lòng điền đầy đủ tên đăng nhập và mật khẩu.');
                }
            });
        </script>
    </body>
</html>
