import java.sql.*;
import java.util.*;

public class MechanicDAO {

    public List<Mechanic> getAllMechanics() throws Exception {
        List<Mechanic> list = new ArrayList<>();
        Class.forName("oracle.jdbc.driver.OracleDriver");

        try (Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "system", "system")) {
            String sql = "SELECT emp_id, username, password, name, phone_number FROM mechanics";
            try (PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Mechanic m = new Mechanic();
                    m.setEmpId(rs.getInt("emp_id"));
                    m.setUsername(rs.getString("username"));
                    m.setPassword(rs.getString("password"));
                    m.setName(rs.getString("name"));
                    m.setPhoneNumber(rs.getString("phone_number"));
                    list.add(m);
                }
            }
        }
        return list;
    }

    public List<Integer> getAssignedMechanicIds() throws Exception {
        List<Integer> assignedIds = new ArrayList<>();
        Class.forName("oracle.jdbc.driver.OracleDriver");

        try (Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "system", "system")) {
            String sql = "SELECT emp_id FROM task_assignment";
            try (PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    assignedIds.add(rs.getInt("emp_id"));
                }
            }
        }
        return assignedIds;
    }
}