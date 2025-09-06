<%@ page import="java.sql.*" %>
<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:xe", "system", "system");

        String sql = "SELECT * FROM mechanics WHERE username = ? AND password = ?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, username);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            session.setAttribute("empId", rs.getInt("emp_id"));
            session.setAttribute("mechanicName", rs.getString("name"));
            rs.close();
            ps.close();
            con.close();

            // ? This is the key fix: use server-side redirect
            response.sendRedirect("mechanicpanel.jsp");
            return;
        } else {
            out.println("<span style='color:red;'>Invalid username or password.</span>");
        }

        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        out.println("<span style='color:red;'>Error: " + e.getMessage() + "</span>");
    }
%>
