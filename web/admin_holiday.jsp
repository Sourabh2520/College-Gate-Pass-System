<%@ page import="java.sql.*, util.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Holiday Notice</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            padding: 40px;
        }

        .container {
            background: #fff;
            padding: 35px;
            width: 460px;
            margin: auto;
            border-radius: 14px;
            box-shadow: 0px 4px 18px rgba(0, 0, 0, 0.2);
            animation: fadeIn 0.6s ease-in-out;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
            font-size: 26px;
        }

        input, textarea {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 15px;
            transition: 0.3s;
        }

        input:focus, textarea:focus {
            border-color: #6a11cb;
            box-shadow: 0 0 8px rgba(106, 17, 203, 0.3);
            outline: none;
        }

        .btn-container {
            margin-top: 15px;
            display: flex;
            justify-content: space-between;
        }

        button {
            width: 48%;
            padding: 12px;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-add {
            background: #28a745;
            color: white;
        }

        .btn-add:hover {
            background: #218838;
        }

        .btn-cancel {
            background: #dc3545;
            color: white;
        }

        .btn-cancel:hover {
            background: #c82333;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

    </style>
</head>
<body>

<div class="container">
    <h2>Add Holiday Notice</h2>

    <form method="post">
        <input type="text" name="title" placeholder="Holiday Title" required>
        <textarea name="description" placeholder="Description..." rows="4" required></textarea>

        <!-- FROM DATE -->
        <label>From Date</label>
        <input type="date" name="from_date" required>

        <!-- TO DATE -->
        <label>To Date</label>
        <input type="date" name="to_date" required>

        <div class="btn-container">
            <button class="btn-add" type="submit">Add Notice</button>
            <button class="btn-cancel" type="button" onclick="window.location.href='admindashboard.jsp'">Cancel</button>
        </div>
    </form>

    <%
        if(request.getMethod().equalsIgnoreCase("POST")){
            try{
                Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(
                    "INSERT INTO holidays(title, description, from_date, to_date) VALUES(?,?,?,?)"
                );
                ps.setString(1, request.getParameter("title"));
                ps.setString(2, request.getParameter("description"));
                ps.setString(3, request.getParameter("from_date"));
                ps.setString(4, request.getParameter("to_date"));
                ps.executeUpdate();
                out.println("<p style='color:green; text-align:center; margin-top:10px;'>Holiday Added Successfully!</p>");
            }catch(Exception e){
                out.println("<p style='color:red; text-align:center; margin-top:10px;'>Error: "+e.getMessage()+"</p>");
            }
        }
    %>

</div>

</body>
</html>
