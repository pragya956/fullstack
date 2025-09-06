import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ImageServlet")
public class ImageServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
      throws ServletException, IOException {
        
        String userId = request.getParameter("id");
        if (userId == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing id");
            return;
        }

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            try (Connection conn = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:xe", "system", "system")) {
                String sql = "SELECT photo FROM user_logs WHERE user_id = ?";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, userId);
                    
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            Blob imageBlob = rs.getBlob("photo");
                            if (imageBlob != null) {
                                response.setContentType("image/jpeg"); // assuming JPEG, adjust if needed
                                OutputStream os;
                                try (InputStream is = imageBlob.getBinaryStream()) {
                                    os = response.getOutputStream();
                                    byte[] buffer = new byte[4096];
                                    int bytesRead = -1;
                                    while ((bytesRead = is.read(buffer)) != -1) {
                                        os.write(buffer, 0, bytesRead);
                                    }
                                }
                                os.close();
                            } else {
                                response.sendError(HttpServletResponse.SC_NOT_FOUND, "No image found for user " + userId);
                            }
                        } else {
                            response.sendError(HttpServletResponse.SC_NOT_FOUND, "User not found: " + userId);
                        }
                    }
                }
            }

        } catch (ClassNotFoundException | SQLException | IOException e) {
            throw new ServletException(e);
        }
    }
}
