package controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import util.DBConnection;

public class EditStudentServlet1 extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact_no");
        String address = request.getParameter("address");

        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "UPDATE students SET name=?, email=?, contact_no=?, address=? WHERE id=?"
            );
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, contact);
            ps.setString(4, address);
            ps.setString(5, id);
            int i = ps.executeUpdate();

            if(i > 0){
                response.sendRedirect("managestudents.jsp?msg=updated");
            } else {
                response.sendRedirect("managestudents.jsp?msg=fail");
            }
        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("managestudents.jsp?msg=error");
        }
    }
}
