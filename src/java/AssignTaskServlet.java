import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.sql.*;

@WebServlet("/AssignTaskServlet")
public class AssignTaskServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String taskIdStr = request.getParameter("taskId");
        String empIdStr = request.getParameter("empId");

        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            int taskId = Integer.parseInt(taskIdStr);
            int empId = Integer.parseInt(empIdStr);

            Class.forName("oracle.jdbc.driver.OracleDriver");
            conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "system");

            String sql = "INSERT INTO task_assignment (id, emp_id, task_status, assigned_time) VALUES (?, ?, ?, CURRENT_TIMESTAMP)";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, taskId);  // Ensure this task ID is unique or handled by DB sequence
            stmt.setInt(2, empId);
            stmt.setString(3, "Assigned");

            stmt.executeUpdate();

            response.sendRedirect("adminpanel.jsp");

        } catch (NumberFormatException | ClassNotFoundException | SQLException | IOException e) {
            request.setAttribute("error", "Error assigning task: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException ignored) {}
        }
    }
}
