package controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import util.DBConnection;

public class DeleteStudentServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement("DELETE FROM students WHERE id=?");
            ps.setString(1, id);
            int i = ps.executeUpdate();

            if(i > 0){
                response.sendRedirect("managestudents.jsp?msg=deleted");
            } else {
                response.sendRedirect("managestudents.jsp?msg=fail");
            }
        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("managestudents.jsp?msg=error");
        }
    }
}
