package dao;
import model.Student;
import util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
public class StudentDAO {
    private Connection conn;
    public StudentDAO() {
        conn = DBConnection.getConnection();
    }
    public boolean addStudent(Student student) {
        String sql = "INSERT INTO students (id, name, password, role, scholar_no, contact_no, email, program, department, class, section, admission_year, address, mother_name, mother_contact_no, father_name, father_contact_no, father_email) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, student.getId());
            ps.setString(2, student.getName());
            ps.setString(3, student.getPassword());
            ps.setString(4, student.getRole());
            ps.setString(5, student.getScholarNo());
            ps.setString(6, student.getContactNo());
            ps.setString(7, student.getEmail());
            ps.setString(8, student.getProgram());
            ps.setString(9, student.getDepartment());      
            ps.setString(10, student.getStudentClass());
            ps.setString(11, student.getSection());
            ps.setInt(12, student.getAdmissionYear());
            ps.setString(13, student.getAddress());
            ps.setString(14, student.getMotherName());
            ps.setString(15, student.getMotherContactNo());
            ps.setString(16, student.getFatherName());
            ps.setString(17, student.getFatherContactNo());
            ps.setString(18, student.getFatherEmail());
            int rows = ps.executeUpdate();
            return rows > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
