<%@page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="dao.UserDAO, model.User, java.nio.charset.StandardCharsets, java.security.MessageDigest"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>Debug User Lookup</title>
    <style>body{font-family:Arial;padding:18px} .box{max-width:720px;background:#f8f9fb;padding:18px;border-radius:8px} label{display:block;margin-top:8px}</style>
</head>
<body>
    <div class="box">
        <h2>Debug: User lookup & password hash</h2>
        <form method="get">
            <label>Username or Email: <input type="text" name="q" value="<%= request.getParameter("q")!=null?request.getParameter("q"):"" %>"/></label>
            <label>Password to check: <input type="text" name="pw" value="<%= request.getParameter("pw")!=null?request.getParameter("pw"):"" %>"/></label>
            <button type="submit">Lookup</button>
        </form>
        <hr/>
        <%
            String q = request.getParameter("q");
            String pw = request.getParameter("pw");
            if (q != null && !q.trim().isEmpty()) {
                UserDAO dao = new UserDAO();
                User u = dao.findByUsernameOrEmail(q.trim());
                if (u == null) {
        %>
                    <div><strong>Result:</strong> User not found for '<%= q %>'</div>
        <%
                } else {
        %>
                    <div><strong>Found user:</strong> <%= u.getUsername() %> (id=<%= u.getId() %>)</div>
                    <div><strong>Full name:</strong> <%= u.getFullName() %></div>
                    <div><strong>Email:</strong> <%= u.getEmail() %></div>
                    <div><strong>IsStaff:</strong> <%= u.isStaff() %></div>
                    <div style="margin-top:8px;background:#fff;padding:10px;border-radius:6px;border:1px solid #ddd">
                        <strong>Stored password_hash:</strong>
                        <pre style="white-space:pre-wrap"><%= u.getPasswordHash() %></pre>
                    </div>
        <%
                    if (pw != null && !pw.isEmpty()) {
                        try {
                            MessageDigest md = MessageDigest.getInstance("SHA-256");
                            byte[] digest = md.digest(pw.getBytes(StandardCharsets.UTF_8));
                            StringBuilder sb = new StringBuilder();
                            for (byte b : digest) sb.append(String.format("%02x", b));
                            String hashed = sb.toString();
        %>
                            <div style="margin-top:8px"><strong>SHA-256(password) :</strong> <code><%= hashed %></code></div>
                            <div style="margin-top:6px"><strong>Match:</strong> <%= hashed.equalsIgnoreCase(u.getPasswordHash()) %></div>
        <%
                        } catch (Exception ex) {
                            out.println("Error computing hash: " + ex.getMessage());
                        }
                    }
                }
            }
        %>
    </div>
</body>
</html>