<%-- 
    Document   : checkuser
    Created on : 30 May, 2025, 10:46:58 AM
    Author     : Pragya Karnean
--%>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String uid = request.getParameter("uid");
    String uname = request.getParameter("uname");

    boolean found = false;

    if (uid != null && uname != null) {
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "system", "system");

            String query = "SELECT * FROM log_in WHERE user_id = ? AND user_name = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, uid);
            ps.setString(2, uname);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) found = true;

            rs.close(); ps.close(); conn.close();
        } catch (Exception e) {
            out.println("<span style='color:red;'>Database error: " + e.getMessage() + "</span>");
        }
    }

    if (found) {
        out.println("<span style='color:green;'>✅ User found. You may continue.</span>");
    } else {
        out.println("<span style='color:red;'>❌ User not found.</span>");
    }
%>

