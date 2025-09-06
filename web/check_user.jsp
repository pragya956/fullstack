<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.ResultSet"%>
<%
  if ("true".equals(request.getParameter("ajax"))) {
    String uid = request.getParameter("uid");
    String uname = request.getParameter("uname");
    boolean found = false;

    if (uid != null && uname != null) {
      try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection conn = DriverManager.getConnection(
          "jdbc:oracle:thin:@localhost:1521:xe", "system", "system"
        );
        PreparedStatement ps = conn.prepareStatement(
          "SELECT * FROM log_in WHERE user_id = ? AND user_name = ?"
        );
        ps.setString(1, uid);
        ps.setString(2, uname);

        ResultSet rs = ps.executeQuery();
        found = rs.next();

        rs.close();
        ps.close();
        conn.close();
      } catch (Exception e) {
        out.println("<span style='color:red;'>Database Error: " + e.getMessage() + "</span>");
      }
    }

    if (found) {
      out.println("<span style='color:green;'>? User found. You may continue.</span>");
    } else {
      out.println("<span style='color:red;'>? User not found in the system.</span>");
    }
  }
%>
