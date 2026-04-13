package controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.UUID;
import util.DBConnection;

public class ForgetPasswordServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");

        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM students WHERE email=?");
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                // ✅ Token generate
                String token = UUID.randomUUID().toString();

                // ✅ Save token in new table
                PreparedStatement insert = conn.prepareStatement(
                    "INSERT INTO password_resets (email, token) VALUES (?, ?) " +
                    "ON DUPLICATE KEY UPDATE token=?"
                );
                insert.setString(1, email);
                insert.setString(2, token);
                insert.setString(3, token);
                insert.executeUpdate();
                insert.close();

                // ✅ Reset link (example: http://localhost:8080/YourApp/reset_password.jsp?token=...)
                String resetLink = "http://localhost:8080/GatePass/reset_password.jsp?token=" + token;

                // ✅ Send Email (yahan tu SendGrid ya SMTP ka use karega)
                // sendEmail(email, "Password Reset", "Click here to reset password: " + resetLink);

                response.sendRedirect("forget_password.jsp?msg=Password reset link sent to your email");
            } else {
                response.sendRedirect("forget_password.jsp?error=Email not found");
            }

            rs.close();
            ps.close();
            conn.close();

        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("forget_password.jsp?error=Something went wrong");
        }
    }
}
