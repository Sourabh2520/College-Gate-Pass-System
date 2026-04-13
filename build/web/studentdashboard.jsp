<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, util.DBConnection" %>
<%@ page session="true" %>
<%
    String id = (String) session.getAttribute("id");
    String role = (String) session.getAttribute("role");

    if(id == null || !"student".equalsIgnoreCase(role)){
        response.sendRedirect("login.jsp");
        return;
    }

    Connection conn = DBConnection.getConnection();
    PreparedStatement psLeaves = conn.prepareStatement(
        "SELECT * FROM leave_requests WHERE student_id=? ORDER BY request_time DESC"
    );
    psLeaves.setString(1, id);
    ResultSet rsLeaves = psLeaves.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard</title>
    <style>
        body { font-family: Arial; background:#f4f4f4; margin:0; }
        .navbar { background:#007BFF; padding:15px; color:white; text-align:center; font-size:22px; }
        .sidebar { width:220px; background:#fff; position:fixed; top:60px; bottom:0; left:0; border-right:1px solid #ddd; padding-top:20px; }
        .sidebar a { display:block; padding:12px 20px; text-decoration:none; color:#333; font-size:16px; }
        .sidebar a:hover { background:#007BFF; color:white; }
        .main-content { margin-left:230px; padding:20px; }
        .card { background:white; padding:20px; margin-bottom:20px; border-radius:8px; box-shadow:0px 2px 6px rgba(0,0,0,0.1); }
        table { width:100%; border-collapse:collapse; }
        th, td { border:1px solid #ddd; padding:8px; text-align:left; }
        th { background:#007BFF; color:white; }
    </style>
</head>
<body>

<div class="navbar">Student Dashboard</div>

<div class="sidebar">
    <a href="#">🏠 Home</a>
    <a href="leave_form.jsp">📝 Leave Apply</a>
    <a href="student_holiday.jsp">🗓 Holiday Notice </a>
    <a href="Profile.jsp">👤 Profile</a>
    <a href="LogoutServlet">🚪 Logout</a>
</div>

<div class="main-content">
    <div class="card">
        <h2>Welcome, <%= id %> 👋</h2>
        <p>Role: <%= role %></p>
    </div>

    <div class="card">
        <h3>Your Leave Requests</h3>
        <table>
            <tr>
                <th>Leave Date</th>
                <th>Leave Time</th>
                <th>Reason</th>
                <th>Father Status</th>
                <th>Admin Status</th>
            </tr>
            <%
                while(rsLeaves.next()){
            %>
            <tr>
                <td><%= rsLeaves.getDate("leave_date") %></td>
                <td><%= rsLeaves.getString("leave_time") %></td>
                <td><%= rsLeaves.getString("reason") %></td>
                <td><%= rsLeaves.getString("father_status") %></td>
                <td><%= rsLeaves.getString("admin_status") %></td>
            </tr>
            <%
                }
                rsLeaves.close();
                psLeaves.close();
            %>
        </table>
    </div>
</div>

</body>
</html>
