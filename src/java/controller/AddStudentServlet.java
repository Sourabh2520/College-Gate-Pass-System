package controller;
import dao.StudentDAO;
import model.Student;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
public class AddStudentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String id = request.getParameter("id");
            String name = request.getParameter("name");
            String password = request.getParameter("password");
            String role = request.getParameter("role");
            String scholarNo = request.getParameter("scholar_no");
            String contactNo = request.getParameter("contact_no");
            String email = request.getParameter("email");
            String program = request.getParameter("program");
            String department = request.getParameter("department");
            String studentClass = request.getParameter("class");
            String section = request.getParameter("section");
            int admissionYear = Integer.parseInt(request.getParameter("admission_year"));
            String address = request.getParameter("address");
            String motherName = request.getParameter("mother_name");
            String motherContactNo = request.getParameter("mother_contact_no");
            String fatherName = request.getParameter("father_name");
            String fatherContactNo = request.getParameter("father_contact_no");
            String fatherEmail = request.getParameter("father_email");
            Student student = new Student(id, name, password, role, scholarNo, contactNo, email,
                    program, department, studentClass, section,
                    admissionYear, address, motherName, motherContactNo,
                    fatherName, fatherContactNo, fatherEmail);
            StudentDAO dao = new StudentDAO();
            if (dao.addStudent(student)) {
                request.setAttribute("message", "✅ Student added successfully!");
            } else {
                request.setAttribute("message", "❌ Failed to add student (duplicate ID/ScholarNo/Email?)");
            }

            RequestDispatcher rd = request.getRequestDispatcher("managestudents.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "⚠ Error: " + e.getMessage());
            RequestDispatcher rd = request.getRequestDispatcher("managestudents.jsp");
            rd.forward(request, response);
        }
    }
}
