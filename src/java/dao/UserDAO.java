package dao;
import java.sql.*;
import model.User;
public class UserDAO {
    private Connection con;
    public UserDAO(Connection con) {
        this.con = con;
    }
    public User validateUser(String id, String password, String role) throws SQLException {
        PreparedStatement ps;
        ResultSet rs;
        if("student".equalsIgnoreCase(role)) {
            ps = con.prepareStatement("SELECT * FROM students WHERE id=? AND password=? AND role='student'");
            ps.setString(1, id.trim());
            ps.setString(2, password.trim());
        } else { 
            ps = con.prepareStatement("SELECT * FROM admin1 WHERE id=? AND password=? AND role='admin'");
            ps.setString(1, id.trim());
            ps.setString(2, password.trim());
        }
        rs = ps.executeQuery();
        if(rs.next()) {
            return new User(rs.getString("id"), rs.getString("password"), rs.getString("role"));
        }
        return null;
    }
}
