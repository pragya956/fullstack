import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

@WebServlet("/ViewServlet")
public class ViewServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            try (Connection conn = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "system", "system")) {

                String sql = "SELECT user_id, user_name, latitude, longitude, photo FROM user_logs";
                try (PreparedStatement ps = conn.prepareStatement(sql);
                     ResultSet rs = ps.executeQuery()) {

                    out.println("<!DOCTYPE html>");
                    out.println("<html><head><meta charset='UTF-8'><title>User Data</title>");
                    
                    // CSS Styling
                    out.println("<style>");
                    out.println("body { font-family: 'Segoe UI', sans-serif; background-color: #f9f9f9; padding: 20px; }");
                    out.println("h2 { text-align: center; color: #333; }");
                    out.println("table { width: 90%; margin: auto; border-collapse: collapse; box-shadow: 0 0 10px rgba(0,0,0,0.1); }");
                    out.println("th, td { padding: 12px 15px; text-align: center; }");
                    out.println("th { background-color: #4CAF50; color: white; }");
                    out.println("tr:nth-child(even) { background-color: #f2f2f2; }");
                    out.println("img { border-radius: 5px; max-height: 100px; max-width: 100px; object-fit: cover; }");
                    out.println("</style>");
                    out.println("</head><body>");

                    out.println("<h2>User Location and Image Records</h2>");
                    out.println("<table border='1'>");
                    out.println("<tr><th>User ID</th><th>User Name</th><th>Latitude</th><th>Longitude</th><th>Image</th></tr>");

                    while (rs.next()) {
                        String uid = rs.getString("user_id");
                        String uname = rs.getString("user_name");
                        String lat = rs.getString("latitude");
                        String lon = rs.getString("longitude");
                        Blob blob = rs.getBlob("photo");

                        byte[] imgBytes = blob.getBytes(1, (int) blob.length());
                        String base64Img = java.util.Base64.getEncoder().encodeToString(imgBytes);

                        out.println("<tr>");
                        out.println("<td>" + uid + "</td>");
                        out.println("<td>" + uname + "</td>");
                        out.println("<td>" + lat + "</td>");
                        out.println("<td>" + lon + "</td>");
                        out.println("<td><img src='data:image/jpeg;base64," + base64Img + "' alt='User Photo'/></td>");
                        out.println("</tr>");
                    }

                    out.println("</table>");
                    out.println("</body></html>");
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            out.println("<p style='color:red; text-align:center;'>Error: " + e.getMessage() + "</p>");
        }
    }
}
