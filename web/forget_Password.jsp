<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Forgot Password</title>
    <style>
        body { font-family: Arial, sans-serif; background:#f4f4f4; }
        .container { 
            width: 400px; margin: 100px auto; background:white; 
            padding:20px; border-radius:8px; 
            box-shadow:0px 2px 6px rgba(0,0,0,0.2);
        }
        h2 { text-align:center; color:#333; }
        input[type="email"] { 
            width:100%; padding:10px; margin:10px 0; 
            border:1px solid #ccc; border-radius:5px; 
        }
        button {
            width:100%; padding:10px; background:#007BFF; 
            color:white; border:none; border-radius:5px; 
            cursor:pointer;
        }
        button:hover { background:#0056b3; }
        .msg { color:green; text-align:center; }
        .error { color:red; text-align:center; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Forgot Password</h2>
        <form action="ForgetPasswordServlet" method="post">
            <label>Enter your registered email:</label>
            <input type="email" name="email" placeholder="Enter Email" required>
            <button type="submit">Send Reset Link</button>
        </form>
        <% 
            String msg = request.getParameter("msg");
            String error = request.getParameter("error");
            if(msg != null) { %>
                <p class="msg"><%= msg %></p>
        <% } else if(error != null) { %>
                <p class="error"><%= error %></p>
        <% } %>
    </div>
</body>
</html>
