package controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import util.DBConnection;

public class ResetPasswordServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String token = request.getParameter("token");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        if(newPassword == null || !newPassword.equals(confirmPassword)) {
            response.sendRedirect("reset_password.jsp?token=" + token + "&error=Passwords do not match");
            return;
        }

        try {
            Connection conn = DBConnection.getConnection();

            // ✅ Get email from token
            PreparedStatement ps = conn.prepareStatement("SELECT email FROM password_resets WHERE token=?");
            ps.setString(1, token);
            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                String email = rs.getString("email");

                // ✅ Update password in students table
                PreparedStatement update = conn.prepareStatement("UPDATE students SET password=? WHERE email=?");
                update.setString(1, newPassword); // ⚠️ hash karna better hai (e.g., BCrypt)
                update.setString(2, email);
                update.executeUpdate();
                update.close();

                // ✅ Delete token after reset
                PreparedStatement del = conn.prepareStatement("DELETE FROM password_resets WHERE token=?");
                del.setString(1, token);
                del.executeUpdate();
                del.close();

                response.sendRedirect("login.jsp?msg=Password reset successful. Please login.");
            } else {
                response.sendRedirect("reset_password.jsp?error=Invalid or expired token");
            }

            rs.close();
            ps.close();
            conn.close();

        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("reset_password.jsp?error=Something went wrong");
        }
    }
}
