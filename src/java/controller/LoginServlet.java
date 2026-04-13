package controller;

import dao.UserDAO;
import model.User;
import util.DBConnection;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id").trim();
        String password = request.getParameter("password").trim();
        String role = request.getParameter("role").trim();

        try {
            UserDAO userDAO = new UserDAO(DBConnection.getConnection());
            User user = userDAO.validateUser(id, password, role);

            if(user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("id", user.getId());
                session.setAttribute("role", user.getRole());

                if("student".equalsIgnoreCase(user.getRole())) {
                    response.sendRedirect("studentdashboard.jsp");
                } else if("admin".equalsIgnoreCase(user.getRole())) {
                    response.sendRedirect("admindashboard.jsp");
                }
            } else {
                request.setAttribute("errorMessage", "❌ Invalid ID/Password/Role");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

        } catch(Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "⚠ Error: " + e.getMessage());
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
