<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, util.DBConnection" %>
<%@ page session="true" %>
<%
    // ✅ Fetch student ID from session
    String studentId = (String) session.getAttribute("id");
    if(studentId == null){
        response.sendRedirect("login.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        conn = DBConnection.getConnection();
        ps = conn.prepareStatement("SELECT * FROM Students WHERE id=?");
        ps.setString(1, studentId);
        rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Student Profile</title>
    <style>
        body { margin: 0; font-family: "Segoe UI", sans-serif; background: linear-gradient(to right, #d7e9f7, #f5f7fa);}
        .container { max-width: 900px; margin: 40px auto; background: #fff; box-shadow: 0 8px 25px rgba(0,0,0,0.1); border-radius: 15px; padding: 30px; animation: fadeIn 0.7s ease-in-out;}
        @keyframes fadeIn { from { opacity: 0; transform: translateY(15px);} to { opacity: 1; transform: translateY(0); } }
        h2 { text-align:center; font-size:28px; color:#333; margin-bottom:10px; }
        .profile-header { text-align:center; margin-bottom:25px; }
        .profile-pic { width:110px; height:110px; background:#e9ecef; border-radius:50%; margin:auto; border:3px solid #4c8bf5; background-image: url('https://cdn-icons-png.flaticon.com/512/848/848043.png'); background-size: cover; background-position:center; }
        .info-grid { display:grid; grid-template-columns:repeat(2, 1fr); gap:18px; margin-top:20px; }
        .info-card { background:#f8fafb; padding:15px 20px; border-radius:10px; box-shadow:0 2px 6px rgba(0,0,0,0.05); }
        .label { font-size:14px; color:#777; margin-bottom:4px; }
        .value { font-size:17px; font-weight:600; color:#333; }
        .buttons { text-align:center; margin-top:30px; }
        button { background:#4c8bf5; color:white; padding:10px 22px; border:none; font-size:16px; cursor:pointer; border-radius:8px; margin:0 10px; transition:0.3s; }
        button:hover { background:#336cd8; }
        .cancel-btn { background:#e74c3c; }
        .cancel-btn:hover { background:#c0392b; }
        @media (max-width:768px) { .info-grid { grid-template-columns:1fr; } }
    </style>
</head>
<body>
<div class="container">
    <div class="profile-header">
        <div class="profile-pic"></div>
        <h2>My Profile</h2>
    </div>

<%
    if(rs.next()){
%>
    <div class="info-grid">
        <div class="info-card"><div class="label">Student ID</div><div class="value"><%= rs.getString("id") %></div></div>
        <div class="info-card"><div class="label">Name</div><div class="value"><%= rs.getString("name") %></div></div>
        <div class="info-card"><div class="label">Scholar No</div><div class="value"><%= rs.getString("scholar_no") %></div></div>
        <div class="info-card"><div class="label">Contact No</div><div class="value"><%= rs.getString("contact_no") %></div></div>
        <div class="info-card"><div class="label">Email</div><div class="value"><%= rs.getString("email") %></div></div>
        <div class="info-card"><div class="label">Program</div><div class="value"><%= rs.getString("program") %></div></div>
        <div class="info-card"><div class="label">Department</div><div class="value"><%= rs.getString("department") %></div></div>
        <div class="info-card"><div class="label">Class</div><div class="value"><%= rs.getString("class") %></div></div>
        <div class="info-card"><div class="label">Section</div><div class="value"><%= rs.getString("section") %></div></div>
        <div class="info-card"><div class="label">Admission Year</div><div class="value"><%= rs.getInt("admission_year") %></div></div>
        <div class="info-card"><div class="label">Address</div><div class="value"><%= rs.getString("address") %></div></div>
        <div class="info-card"><div class="label">Mother Name</div><div class="value"><%= rs.getString("mother_name") %></div></div>
        <div class="info-card"><div class="label">Mother Contact</div><div class="value"><%= rs.getString("mother_contact_no") %></div></div>
        <div class="info-card"><div class="label">Father Name</div><div class="value"><%= rs.getString("father_name") %></div></div>
        <div class="info-card"><div class="label">Father Contact</div><div class="value"><%= rs.getString("father_contact_no") %></div></div>
        <div class="info-card"><div class="label">Father Email</div><div class="value"><%= rs.getString("father_email") %></div></div>
    </div>

    <div class="buttons">
        <button onclick="window.history.back()">« Back</button>
        <button class="cancel-btn" onclick="window.location.href='studentdashboard.jsp'">Cancel</button>
    </div>

<%
    } else {
%>
    <p style="color:red; text-align:center; font-size:18px;">Student data not found!</p>
<%
    }
%>
</div>
</body>
</html>

<%
    } catch(Exception e){
        out.println("<p style='color:red;text-align:center;'>Error: " + e.getMessage() + "</p>");
    } finally {
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(conn != null) conn.close();
    }
%>
