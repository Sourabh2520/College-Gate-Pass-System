<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background: #eef2f7;
        }

        /* NAVBAR */
        .navbar {
            height: 60px;
            background: #007BFF;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 22px;
            font-weight: 600;
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            box-shadow: 0px 3px 10px rgba(0,0,0,0.2);
        }

        /* SIDEBAR */
        .sidebar {
            width: 220px;
            background: #ffffff;
            position: fixed;
            top: 60px;
            bottom: 0;
            left: 0;
            border-right: 1px solid #ddd;
            padding-top: 20px;
            box-shadow: 2px 0 6px rgba(0,0,0,0.05);
        }

        .sidebar a {
            display: block;
            padding: 14px 20px;
            text-decoration: none;
            color: #333;
            font-size: 16px;
            font-weight: 500;
            transition: 0.3s;
        }

        .sidebar a:hover {
            background: #007BFF;
            color: white;
            border-radius: 4px;
            margin-right: 8px;
        }

        /* MAIN CONTENT */
        .main {
            margin-left: 240px;
            padding: 90px 20px;
        }

        /* CARD */
        .card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0px 3px 8px rgba(0,0,0,0.1);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-3px);
            box-shadow: 0px 6px 18px rgba(0,0,0,0.15);
        }

        h2 {
            margin-top: 0;
        }

    </style>
</head>
<body>

    <div class="navbar">
        Admin Dashboard
    </div>

    <div class="sidebar">
        <a href="#">🏠 Home</a>
        <a href="managestudents.jsp">👨‍🎓 Manage Students</a>
        <a href="admin_holiday.jsp">👩‍🏫 Manage Holidays</a>
        <a href="admin_leave_requests.jsp">📝 Leave Request</a>
        <a href="LogoutServlet">🚪 Logout</a>
    </div>

    <div class="main">
    <div class="card">
        <h2>Welcome, <%= session.getAttribute("id") %> 👋</h2>
        <p>Role: <%= session.getAttribute("role") %></p>
    </div>

    <!-- ADMIN ACTIONS -->
    <div style="display: flex; flex-wrap: wrap; gap: 20px; margin-top: 30px;">
        <div class="card" style="flex: 1 1 300px;">
            <h3>Manage Students</h3>
            <p>View, add, edit, or remove students. Ensure student data is up-to-date and accurate.</p>
        </div>

        <div class="card" style="flex: 1 1 300px;">
            <h3>Manage Holidays</h3>
            <p>Create and update holidays or notices. Inform students and staff about upcoming holidays or events.</p>
        </div>

        <div class="card" style="flex: 1 1 300px;">
            <h3>Leave Requests</h3>
            <p>Approve or reject leave requests from students or staff. Track pending and past requests easily.</p>
        </div>

        <div class="card" style="flex: 1 1 300px;">
            <h3>GatePass Requests</h3>
            <p>Review gate pass requests, approve or reject them, and monitor daily gate pass usage.</p>
        </div>

        <div class="card" style="flex: 1 1 300px;">
            <h3>Reports & Analytics</h3>
            <p>View statistics like total gate passes issued, pending approvals, and user activity for better management.</p>
        </div>

        <div class="card" style="flex: 1 1 300px;">
            <h3>Notifications</h3>
            <p>Send emails or SMS to students/staff about approvals, rejections, or important notices.</p>
        </div>
    </div>
</div>

</body>
</html>
