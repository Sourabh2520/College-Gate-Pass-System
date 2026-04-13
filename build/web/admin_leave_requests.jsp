<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, util.DBConnection" %>
<%@ page session="true" %>
<%
    String msg = request.getParameter("msg");
    String error = request.getParameter("error");

    String role = (String) session.getAttribute("role");
    if (role == null || !"admin".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;

    try {
        conn = DBConnection.getConnection();
        stmt = conn.prepareStatement("SELECT * FROM leave_requests ORDER BY request_time DESC");
        rs = stmt.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin - Leave Requests</title>
    <style>

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            padding: 40px;
            margin: 0;
        }

        .container {
            width: 95%;
            margin: auto;
            background: #ffffff;
            padding: 25px 30px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.25);
            animation: fadeIn 0.6s ease-in-out;
        }

        h2 {
            text-align: center;
            font-size: 30px;
            margin-bottom: 20px;
            color: #333;
        }

        .message {
            text-align: center;
            font-size: 17px;
            margin-bottom: 10px;
        }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 10px;
        }

        th {
            background: #007bff;
            color: white;
            padding: 12px;
            border-radius: 6px;
            font-size: 15px;
        }

        td {
            background: #ffffff;
            padding: 12px;
            border-radius: 6px;
            text-align: center;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            font-size: 14px;
        }

        /* Row hover effect */
        tr:hover td {
            background: #f0f7ff;
            transition: 0.3s;
        }

        /* Status Colors */
        .status-approved { color: #28a745; font-weight: 600; }
        .status-rejected { color: #dc3545; font-weight: 600; }
        .status-pending { color: #ff9800; font-weight: 600; }

        /* Buttons */
        a.btn {
            padding: 8px 14px;
            background: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
            display: inline-block;
            transition: 0.3s;
        }

        a.btn:hover {
            background: #218838;
        }

        a.reject {
            background: #dc3545;
        }

        a.reject:hover {
            background: #c82333;
        }

        .disabled {
            color: #777;
            font-weight: bold;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(25px); }
            to { opacity: 1; transform: translateY(0); }
        }

    </style>
</head>
<body>

<div class="container">

    <h2>📌 Admin - Leave Requests</h2>

    <% if(msg != null) { %>
        <p class="message" style="color:green;"><%= msg %></p>
    <% } %>

    <% if(error != null) { %>
        <p class="message" style="color:red;"><%= error %></p>
    <% } %>

    <table>
        <tr>
            <th>Student ID</th>
            <th>Name</th>
            <th>Date</th>
            <th>Time</th>
            <th>Reason</th>
            <th>Father Status</th>
            <th>Admin Status</th>
            <th>Action</th>
        </tr>

        <%
            while(rs.next()){
                int id = rs.getInt("id");
                String fatherStatus = rs.getString("father_status");
                String adminStatus = rs.getString("admin_status");

                if(fatherStatus == null) fatherStatus = "Pending";
                if(adminStatus == null) adminStatus = "Pending";

                String fatherClass = fatherStatus.equalsIgnoreCase("Approved") ? "status-approved" :
                                    fatherStatus.equalsIgnoreCase("Rejected") ? "status-rejected" : "status-pending";

                String adminClass = adminStatus.equalsIgnoreCase("Approved") ? "status-approved" :
                                   adminStatus.equalsIgnoreCase("Rejected") ? "status-rejected" : "status-pending";
        %>

        <tr>
            <td><%= rs.getString("student_id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getDate("leave_date") %></td>
            <td><%= rs.getString("leave_time") %></td>
            <td><%= rs.getString("reason") %></td>

            <td class="<%= fatherClass %>"><%= fatherStatus %></td>
            <td class="<%= adminClass %>"><%= adminStatus %></td>

            <td>
                <%
                    if(fatherStatus.equalsIgnoreCase("Pending")) {
                %>
                        <span class="disabled">Waiting for Father Approval</span>
                <%
                    } else if(fatherStatus.equalsIgnoreCase("Rejected")) {
                %>
                        <span class="disabled">Finalized</span>
                <%
                    } else if(fatherStatus.equalsIgnoreCase("Approved") && adminStatus.equalsIgnoreCase("Pending")) {
                %>
                      <a href="LeaveActionServlet?action=approve&id=<%= id %>&role=admin" class="btn">Approve</a>
<a href="LeaveActionServlet?action=reject&id=<%= id %>&role=admin" class="btn reject">Reject</a>

                <%
                    } else {
                %>
                        <span class="disabled">Finalized</span>
                <%
                    }
                %>
            </td>
        </tr>

        <% } %>

    </table>

</div>
<div style="position: fixed; bottom: 20px; left: 20px;">
    <button onclick="window.location.href='admindashboard.jsp'" 
            style="
                background:#dc3545; 
                color:white; 
                padding:12px 20px; 
                border:none; 
                border-radius:8px; 
                cursor:pointer;
                font-size:16px;
                box-shadow: 0 4px 8px rgba(0,0,0,0.2);
                transition: 0.3s;
            "
            onmouseover="this.style.background='#c82333'"
            onmouseout="this.style.background='#dc3545'">
        Cancel
    </button>
</div>

</body>
</html>

<%
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception ignored) {}
        try { if (stmt != null) stmt.close(); } catch (Exception ignored) {}
        try { if (conn != null) conn.close(); } catch (Exception ignored) {}
    }
%>
