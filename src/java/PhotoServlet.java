import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class PhotoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String taskIdStr = request.getParameter("task_id");
        if (taskIdStr == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing task_id parameter");
            return;
        }

        int taskId = Integer.parseInt(taskIdStr);

        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "SYSTEM", "your_password");

            String sql = "SELECT PHOTO FROM USER_LOGS WHERE TASK_ID = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, taskId);
            rs = stmt.executeQuery();

            if (rs.next()) {
                Blob photoBlob = rs.getBlob("PHOTO");
                if (photoBlob != null) {
                    response.setContentType("image/jpeg"); // or image/png
                    InputStream input = photoBlob.getBinaryStream();
                    OutputStream output = response.getOutputStream();

                    byte[] buffer = new byte[4096];
                    int bytesRead;
                    while ((bytesRead = input.read(buffer)) != -1) {
                        output.write(buffer, bytesRead, bytesRead);
                    }

                    input.close();
                    output.flush();
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "No photo available");
                }
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "No record found");
            }

        } catch (ClassNotFoundException | SQLException | IOException e) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error fetching image");
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (stmt != null) stmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}
