<%@ page import="java.sql.*" %>
<%
String username = request.getParameter("username");
String password = request.getParameter("password");

Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "system");
    
    String sql = "SELECT * FROM admin_users WHERE username=? AND password=?";
    ps = conn.prepareStatement(sql);
    ps.setString(1, username);
    ps.setString(2, password);
    rs = ps.executeQuery();
    
    if (rs.next()) {
        out.println("<span style='color:green;'>?Login successful. Redirecting to your panel...</span>");
    } else {
        out.println("<span style='color:red;'>? Invalid username or password.</span>");
    }

} catch (Exception e) {
    out.println("<span style='color:red;'>? Error: " + e.getMessage() + "</span>");
} finally {
    if (rs != null) try { rs.close(); } catch (Exception ignored) {}
    if (ps != null) try { ps.close(); } catch (Exception ignored) {}
    if (conn != null) try { conn.close(); } catch (Exception ignored) {}
}
%>


