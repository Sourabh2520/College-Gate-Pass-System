<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Reset Password</title>
    <style>
        body { font-family: Arial; background:#f4f4f4; }
        .container { width:400px; margin:100px auto; background:white; padding:20px; border-radius:8px; }
        input { width:100%; padding:10px; margin:10px 0; border:1px solid #ccc; border-radius:5px; }
        button { width:100%; padding:10px; background:#007BFF; color:white; border:none; border-radius:5px; }
    </style>
</head>
<body>
<div class="container">
    <h2>Reset Your Password</h2>
    <form action="ResetPasswordServlet" method="post">
        <input type="hidden" name="token" value="<%= request.getParameter("token") %>">
        <label>New Password:</label>
        <input type="password" name="newPassword" required>
        <label>Confirm Password:</label>
        <input type="password" name="confirmPassword" required>
        <button type="submit">Reset Password</button>
    </form>
</div>
</body>
</html>
