<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, util.DBConnection" %>
<%@ page session="true" %>
<%
    String studentId = (String) session.getAttribute("id");
    if(studentId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection conn = DBConnection.getConnection();
    PreparedStatement ps = conn.prepareStatement("SELECT * FROM students WHERE id=?");
    ps.setString(1, studentId);
    ResultSet rs = ps.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Leave Application</title>

    <style>

        /* Same Gradient Background */
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            margin: 0;
            padding: 40px 0;
        }

        /* Same White Card Container */
        .container {
            width: 650px;
            background: #ffffff;
            margin: auto;
            padding: 30px 35px;
            border-radius: 15px;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.25);
            animation: fadeIn 0.7s ease-in-out;
        }

        /* Heading */
        h2 {
            text-align: center;
            color: #333;
            font-size: 28px;
            margin-bottom: 15px;
            font-weight: 700;
        }

        /* Input fields */
        input, textarea {
            width: 100%;
            padding: 12px;
            margin: 10px 0 15px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
            transition: 0.3s;
        }

        /* Glow Focus */
        input:focus, textarea:focus {
            border-color: #6a11cb;
            box-shadow: 0 0 8px rgba(106, 17, 203, 0.4);
            outline: none;
        }

        input[readonly] {
            background: #f1f1f1;
            font-weight: bold;
        }

        /* Line Break */
        hr {
            border: 0;
            border-top: 1px solid #ddd;
            margin: 25px 0;
        }

        /* Buttons */
        .btn-group {
            display: flex;
            justify-content: space-between;
            gap: 12px;
            margin-top: 20px;
        }

        button {
            padding: 12px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            transition: 0.3s ease;
        }

        .btn-cancel {
            background: #dc3545;
            color: white;
        }
        .btn-cancel:hover {
            background: #b21f2d;
        }

        .btn-submit {
            background: #28a745;
            color: white;
        }
        .btn-submit:hover {
            background: #1e7e34;
        }

        /* Animation */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(40px); }
            to { opacity: 1; transform: translateY(0); }
        }

    </style>
</head>

<body>
<div class="container">
    <h2>📝 Leave Application Form</h2>

    <form action="LeaveRequestServlet" method="post">
    <%
        if(rs.next()){
    %>

        <!-- Student Info (Readonly) -->
        <input type="text" name="id" value="<%= rs.getString("id") %>" readonly>
        <input type="text" name="name" value="<%= rs.getString("name") %>" readonly>
        <input type="text" name="scholar_no" value="<%= rs.getString("scholar_no") %>" readonly>
        <input type="text" name="contact_no" value="<%= rs.getString("contact_no") %>" readonly>
        <input type="email" name="email" value="<%= rs.getString("email") %>" readonly>
        <input type="text" name="program" value="<%= rs.getString("program") %>" readonly>
        <input type="text" name="department" value="<%= rs.getString("department") %>" readonly>
        <input type="text" name="student_class" value="<%= rs.getString("class") %>" readonly>
        <input type="text" name="section" value="<%= rs.getString("section") %>" readonly>
        <input type="text" name="admission_year" value="<%= rs.getInt("admission_year") %>" readonly>
        <input type="text" name="address" value="<%= rs.getString("address") %>" readonly>
        <input type="text" name="mother_name" value="<%= rs.getString("mother_name") %>" readonly>
        <input type="text" name="father_name" value="<%= rs.getString("father_name") %>" readonly>
        <input type="text" name="father_contact_no" value="<%= rs.getString("father_contact_no") %>" readonly>
        <input type="email" name="father_email" value="<%= rs.getString("father_email") %>" readonly>

        <hr>

        <!-- Leave Application Fields -->
        <input type="date" name="leave_date" required>
        <input type="text" name="leave_time" placeholder="e.g., 10:00 AM - 2:00 PM" required>
        <textarea name="reason" placeholder="Write your reason..." rows="4" required></textarea>

        <!-- Buttons -->
        <div class="btn-group">
            <button type="button" class="btn-cancel" onclick="window.location.href='studentdashboard.jsp'">Cancel</button>
            <button type="submit" class="btn-submit" onclick="window.location.href='studentdashboard.jsp'">Submit Leave</button>
        </div>

    <%
        }
        rs.close();
        ps.close();
    %>
    </form>
</div>
</body>
</html>
