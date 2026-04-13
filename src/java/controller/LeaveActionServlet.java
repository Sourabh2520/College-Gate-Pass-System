package controller;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import util.DBConnection;
import com.sendgrid.*;
public class LeaveActionServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");  
        String idStr = request.getParameter("id");
        String role = request.getParameter("role");      
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT father_status, admin_status FROM leave_requests WHERE id=?");
            ps.setInt(1, Integer.parseInt(idStr));
            ResultSet rs = ps.executeQuery();
            if (!rs.next()) {
                response.sendRedirect("error.jsp?msg=Invalid Request!");
                return;
            }
            String fatherStatus = rs.getString("father_status");
            String adminStatus = rs.getString("admin_status");
            rs.close();
            ps.close();
                      if (action.equals("view")) {
                response.sendRedirect("admin_leave_requests.jsp?id=" + idStr);
                return;
            }
                      if (role.equals("admin")) {
      if (!fatherStatus.equals("Approved")) {
                    response.sendRedirect("admin_leave_requests.jsp?error=Father must approve first");
                    return;
                }
                if (!adminStatus.equals("Pending")) {
                    response.sendRedirect("admin_leave_requests.jsp?error=Already finalized by Admin");
                    return;
                }
            }
            // Father duplicate check
            if (role.equals("father")) {
                if (!fatherStatus.equals("Pending")) {
                    response.getWriter().write("⚠ Already finalized!");
                    return;
                }
            }
            String newStatus = action.equals("approve") ? "Approved" : "Rejected";
            String column = role.equals("father") ? "father_status" : "admin_status";
            PreparedStatement update = conn.prepareStatement(
                "UPDATE leave_requests SET " + column + "=? WHERE id=?"
            );
            update.setString(1, newStatus);
            update.setInt(2, Integer.parseInt(idStr));
            update.executeUpdate();
            update.close();
                      PreparedStatement ps2 = conn.prepareStatement(
                "SELECT student_email, name, leave_date, leave_time, reason FROM leave_requests WHERE id=?"
            );
            ps2.setInt(1, Integer.parseInt(idStr));
            ResultSet rs2 = ps2.executeQuery();
            String studentEmail = "";
            String studentName = "";
            String lDate = "";
            String lTime = "";
            String lReason = "";
            if (rs2.next()) {
                studentEmail = rs2.getString("student_email");
                studentName = rs2.getString("name");
                lDate = rs2.getString("leave_date");
                lTime = rs2.getString("leave_time");
                lReason = rs2.getString("reason");
            }
           rs2.close();
            ps2.close();
            // **Email Content**
            String subject = "Leave Request Update";
            String content =
                "Hello " + studentName + ",\n\n" +
                "Your leave request has been updated.\n\n" +
                "Action By: " + (role.equals("father") ? "Father" : "Admin") + "\n" +
                "Action Taken: " + newStatus + "\n\n" +
                "Leave Date: " + lDate + "\n" +
                "Leave Time: " + lTime + "\n" +
                "Reason: " + lReason + "\n\n" +
                "Thank you.";
          
            SendGrid sg = new SendGrid("YOUR_API_KEY");
            Email from = new Email("YOUR_GMAIL");
            Email to = new Email(studentEmail);
            Mail mail = new Mail(from, subject, to, new Content("text/plain", content));
            Request reqMail = new Request();
            reqMail.setMethod(Method.POST);
            reqMail.setEndpoint("mail/send");
            reqMail.setBody(mail.build());
            sg.api(reqMail);
          
            conn.close();

            if (role.equals("admin")) {
                response.sendRedirect("admin_leave_requests.jsp?msg=Admin " + newStatus + " Successfully");
            } else {
                response.getWriter().write("✔ Father " + newStatus + " Successfully!");
            }

        } catch (Exception e) {
            response.sendRedirect("admin_leave_requests.jsp?error=" + e.getMessage());
        }
    }
}