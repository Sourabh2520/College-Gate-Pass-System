
package controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import util.DBConnection;
import com.sendgrid.*;

public class LeaveRequestServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String studentId = request.getParameter("id");
        String name = request.getParameter("name");
        String leaveDate = request.getParameter("leave_date");
        String leaveTime = request.getParameter("leave_time");
        String reason = request.getParameter("reason");
        String fatherEmail = request.getParameter("father_email");
        String studentEmail = request.getParameter("email");

        try {
            Connection conn = DBConnection.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO leave_requests(student_id,name,leave_date,leave_time,reason,father_email,student_email,father_status,admin_status) VALUES(?,?,?,?,?,?,?,?,?)",
                Statement.RETURN_GENERATED_KEYS
            );

            ps.setString(1, studentId);
            ps.setString(2, name);
            ps.setDate(3, java.sql.Date.valueOf(leaveDate));
            ps.setString(4, leaveTime);
            ps.setString(5, reason);
            ps.setString(6, fatherEmail);
            ps.setString(7, studentEmail);
            ps.setString(8, "Pending");
            ps.setString(9, "Pending");

            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            rs.next();
            int leaveId = rs.getInt(1);

            rs.close();
            ps.close();

            // ✅ FIXED BASE URL (IMPORTANT)
            String baseUrl = request.getScheme() + "://" +
                             request.getServerName() + ":" +
                             request.getServerPort() +
                             request.getContextPath() +
                             "/LeaveActionServlet";

            String acceptLink = baseUrl + "?action=approve&id=" + leaveId + "&role=father";
            String rejectLink = baseUrl + "?action=reject&id=" + leaveId + "&role=father";
            String adminLink  = baseUrl + "?action=view&id=" + leaveId + "&role=admin";

            String adminEmail = "YOU_GMAIL";
            String fromEmail = "YOU_GMAIL";

            String subject = "New Leave Request from " + name;

            String adminContentStr =
                "A new Leave Request has been submitted.\n\n"
                + "Student ID: " + studentId + "\n"
                + "Name: " + name + "\n"
                + "Leave Date: " + leaveDate + "\n"
                + "Leave Time: " + leaveTime + "\n"
                + "Reason: " + reason + "\n\n"
                + "👉 Review Request: " + adminLink;

            String fatherContentStr =
                "Dear Parent,\n\nYour child has requested leave.\n\n"
                + "Leave Date: " + leaveDate + "\n"
                + "Leave Time: " + leaveTime + "\n"
                + "Reason: " + reason + "\n\n"
                + "✔ Accept: " + acceptLink + "\n"
                + "✖ Reject: " + rejectLink;

            // ✅ SENDGRID
            SendGrid sg = new SendGrid("YOUR_API_KEY");

            Email from = new Email(fromEmail);

            // Admin Mail
            Mail mailAdmin = new Mail(from, subject, new Email(adminEmail),
                    new Content("text/plain", adminContentStr));

            Request reqAdmin = new Request();
            reqAdmin.setMethod(Method.POST);
            reqAdmin.setEndpoint("mail/send");
            reqAdmin.setBody(mailAdmin.build());
            sg.api(reqAdmin);

            // Father Mail
            Mail mailFather = new Mail(from, "Leave Permission Request", new Email(fatherEmail),
                    new Content("text/plain", fatherContentStr));

            Request reqFather = new Request();
            reqFather.setMethod(Method.POST);
            reqFather.setEndpoint("mail/send");
            reqFather.setBody(mailFather.build());
            sg.api(reqFather);

            request.setAttribute("message", "Leave request submitted successfully!");
            request.getRequestDispatcher("leave_form.jsp").forward(request, response);

        } catch(Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Error: " + e.getMessage());
            request.getRequestDispatcher("leave_form.jsp").forward(request, response);
        }
    }
}
