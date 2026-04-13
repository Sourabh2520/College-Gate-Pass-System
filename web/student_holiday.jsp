<%@ page import="java.sql.*, util.DBConnection" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Holiday Notices</title>
    <style>
        body { 
            font-family: Arial; 
            background:#eef2f3; 
            padding:30px; 
        }

        h1 {
            text-align:center;
            margin-bottom:20px;
            color:#333;
            font-size:28px;
        }

        form { margin-bottom:30px; text-align:center; }

        select {
            padding:8px 12px;
            font-size:15px;
            border-radius:6px;
            border:1px solid #ccc;
        }

        .grid {
            display:grid;
            grid-template-columns:repeat(auto-fit, minmax(280px, 1fr));
            gap:20px;
        }

        .card {
            background:white;
            padding:20px;
            border-radius:12px;
            box-shadow:0 4px 12px rgba(0,0,0,0.1);
            transition:0.3s;
            border-left:6px solid #007bff;
        }

        .card:hover {
            transform:translateY(-5px);
            box-shadow:0 8px 20px rgba(0,0,0,0.2);
        }

        .date {
            font-size:15px;
            color:#007bff;
            font-weight:bold;
        }

        .title {
            font-size:20px;
            font-weight:bold;
            margin:10px 0;
            color:#333;
        }

        .desc {
            font-size:15px;
            color:#555;
        }

        .alert-today {
            background:#007bff;  /* Blue color */
            color:white;          /* White text */
            padding:15px; 
            border-radius:10px; 
            margin-bottom:20px;
            box-shadow:0 3px 10px rgba(0,0,0,0.1);
            font-size:22px;
            text-align:center;
        }
    </style>
</head>
<body>

<%
    // ====== TODAY'S HOLIDAY ALERT ======
    java.util.Date today = new java.util.Date();
    java.sql.Date sqlToday = new java.sql.Date(today.getTime());
    String todayHolidayTitle = null;
    String todayHolidayDesc = null;

    try {
        Connection conn2 = DBConnection.getConnection();
        PreparedStatement ps2 = conn2.prepareStatement(
            "SELECT * FROM holidays WHERE ? BETWEEN from_date AND to_date"
        );
        ps2.setDate(1, sqlToday);
        ResultSet rs2 = ps2.executeQuery();
        
        if(rs2.next()){
            todayHolidayTitle = rs2.getString("title");
            todayHolidayDesc = rs2.getString("description");
        }
    } catch(Exception e){}
%>

<% if(todayHolidayTitle != null) { %>
<div class="alert-today">
     <b>Today is Holiday  :   </b> <%= todayHolidayTitle %> <br>
     <small><%= todayHolidayDesc %></small>
</div>
<% } %>

<h1> Upcoming Holiday Notices</h1>

<!-- ====== MONTH FILTER DROPDOWN ====== -->
<form method="get">
    <label>Select Month:</label>
    <select name="month" onchange="this.form.submit()">
        <option value="">All</option>
        <option value="01" <%= "01".equals(request.getParameter("month")) ? "selected" : "" %>>January</option>
        <option value="02" <%= "02".equals(request.getParameter("month")) ? "selected" : "" %>>February</option>
        <option value="03" <%= "03".equals(request.getParameter("month")) ? "selected" : "" %>>March</option>
        <option value="04" <%= "04".equals(request.getParameter("month")) ? "selected" : "" %>>April</option>
        <option value="05" <%= "05".equals(request.getParameter("month")) ? "selected" : "" %>>May</option>
        <option value="06" <%= "06".equals(request.getParameter("month")) ? "selected" : "" %>>June</option>
        <option value="07" <%= "07".equals(request.getParameter("month")) ? "selected" : "" %>>July</option>
        <option value="08" <%= "08".equals(request.getParameter("month")) ? "selected" : "" %>>August</option>
        <option value="09" <%= "09".equals(request.getParameter("month")) ? "selected" : "" %>>September</option>
        <option value="10" <%= "10".equals(request.getParameter("month")) ? "selected" : "" %>>October</option>
        <option value="11" <%= "11".equals(request.getParameter("month")) ? "selected" : "" %>>November</option>
        <option value="12" <%= "12".equals(request.getParameter("month")) ? "selected" : "" %>>December</option>
    </select>
</form>

<div class="grid">
<%
    try {
        Connection conn = DBConnection.getConnection();
        String month = request.getParameter("month");
        PreparedStatement ps;

        if(month != null && !month.equals("")){
            ps = conn.prepareStatement(
                "SELECT * FROM holidays WHERE MONTH(from_date)=? ORDER BY from_date ASC"
            );
            ps.setInt(1, Integer.parseInt(month));
        } else {
            ps = conn.prepareStatement(
                "SELECT * FROM holidays ORDER BY from_date ASC"
            );
        }

        ResultSet rs = ps.executeQuery();
        
        while(rs.next()){
%>
    <div class="card">
        <div class="date">
            <%= rs.getDate("from_date") %> To <%= rs.getDate("to_date") %>
        </div>
        <div class="title"><%= rs.getString("title") %></div>
        <div class="desc"><%= rs.getString("description") %></div>
    </div>
<%
        }
    } catch(Exception e){
        out.println("<p style='color:red; text-align:center;'>Error: "+e.getMessage()+"</p>");
    }
%>
</div>
<!-- CANCEL BUTTON -->
<div style="position: fixed; bottom: 20px; left: 20px;">
    <button onclick="window.location.href='studentdashboard.jsp'" 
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
