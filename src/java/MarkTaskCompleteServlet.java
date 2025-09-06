import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/markTaskComplete") // This MUST match the form action
public class MarkTaskCompleteServlet extends HttpServlet {

    /**
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int taskId = Integer.parseInt(request.getParameter("taskId"));

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            try (Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:xe", "system", "system")) {
                String sql = "UPDATE task_assignment SET task_status = 'Completed' WHERE id = ?";
                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setInt(1, taskId);
                    ps.executeUpdate();
                }
            }

            response.sendRedirect("mechanicpanel.jsp");
        } catch (ClassNotFoundException | SQLException | IOException e) {
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
