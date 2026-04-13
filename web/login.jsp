<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login | GatePass</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #e9eff5;
        }

        .container {
            display: flex;
            height: 100vh;
        }
        .left-panel {
            flex: 65%;
            background: url('sageimage2.jpg') no-repeat center/cover;
            position: relative;
        }
.left-panel::after {
            content: "";
            position: absolute;
            inset: 0;
            background: rgba(0, 0, 0, 0.35);
        }


        .right-panel {
            flex: 35%;
            background: #ffffffee;
            backdrop-filter: blur(8px);
            box-shadow: -5px 0 15px rgba(0,0,0,0.1);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 40px;
        }

        .logo img {
            height: 90px;
        }

        .university-name {
            margin-top: 12px;
            font-size: 20px;
            font-weight: 700;
            color: #333;
            text-align: center;
        }

        .address {
            font-size: 13px;
            color: #666;
            margin-top: 4px;
            margin-bottom: 20px;
        }

        h2 {
            margin-top: 10px;
            margin-bottom: 10px;
            color: #007BFF;
            font-size: 24px;
        }
        form {
            width: 100%;
            max-width: 320px;
        }
input[type=text], input[type=password], select {
            width: 100%;
            padding: 12px;
            margin: 12px 0;
            border-radius: 6px;
            border: 1px solid #b9c1cc;
            font-size: 15px;
            background: #f8f9fc;
            transition: 0.3s;
        }
        input:focus, select:focus {
            border-color: #007BFF;
            box-shadow: 0 0 5px rgba(0,123,255,0.4);
            outline: none;
        }
        input[type=submit] {
            width: 100%;
            padding: 12px;
            background: linear-gradient(45deg, #007BFF, #0056b3);
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: 0.3s;
        }

        input[type=submit]:hover {
            background: linear-gradient(45deg, #0056b3, #004099);
            transform: translateY(-2px);
        }

        .links {
            margin-top: 18px;
            text-align: center;
            font-size: 14px;
        }

        .links a {
            color: #007BFF;
            text-decoration: none;
        }

        .links a:hover {
            text-decoration: underline;
        }

        .error {
            margin-top: 12px;
            color: red;
            font-size: 14px;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="left-panel"></div>

    <div class="right-panel">

        <div class="logo">
            <img src="sage image11.jpg" alt="SAGE Logo" />
        </div>

        <div class="university-name">Sage University Indore</div>
        <div class="address">Indore, Madhya Pradesh - 452020</div>

        <h2>Sign In</h2>

        <form action="LoginServlet" method="post">
            <input type="text" name="id" placeholder="User ID" required />
            <input type="password" name="password" placeholder="Password" required />

            <select name="role" required>
                <option value="" disabled selected>Select Role</option>
                <option value="student">Student</option>
                <option value="admin">Admin</option>
            </select>

            <input type="submit" value="Sign In" />
        </form>

        <div class="links">
            <a href="forget_Password.jsp">Forgot Password?</a> |
            <a href="#">Sign Up</a>
        </div>

        <div class="error">
            ${errorMessage != null ? errorMessage : ""}
        </div>

    </div>

</div>

</body>
</html>
