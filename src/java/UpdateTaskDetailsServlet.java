import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;

@MultipartConfig(maxFileSize = 16177215) // 16MB
public class UpdateTaskDetailsServlet extends HttpServlet {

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
        String latitude = request.getParameter("latitude");
        String longitude = request.getParameter("longitude");

        InputStream photoInput = null;
        Part filePart = request.getPart("photo");
        if (filePart != null) {
            photoInput = filePart.getInputStream();
        }

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "system", "system");

            String sql = "UPDATE user_logs SET latitude = ?, longitude = ?, photo = ? WHERE task_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, latitude);
            ps.setString(2, longitude);
            if (photoInput != null) {
                ps.setBlob(3, photoInput);
            } else {
                ps.setNull(3, Types.BLOB);
            }
            ps.setInt(4, taskId);

            int rows = ps.executeUpdate();
            ps.close();
            con.close();

            if (rows > 0) {
                response.sendRedirect("mechanicpanel.jsp?message=Task details updated successfully");
            } else {
                response.sendRedirect("mechanicpanel.jsp?message=No matching task found");
            }

        } catch (ClassNotFoundException | SQLException | IOException e) {
            response.sendRedirect("mechanicpanel.jsp?message=Error: " + e.getMessage());
        }
    }
}
