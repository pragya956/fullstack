<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Uploaded User Data</title>
    <style>
        table {
            width: 90%;
            border-collapse: collapse;
            margin: 30px auto;
        }
        th, td {
            padding: 10px;
            border: 1px solid #999;
            text-align: center;
        }
        img {
            border: 1px solid #ccc;
            padding: 4px;
            width: 100px;
            height: 100px;
        }
        h2 {
            text-align: center;
            margin-top: 30px;
        }
    </style>
</head>
<body>
<h2>Uploaded User Entries</h2>
<table>
    <tr>
        <th>User ID</th>
        <th>User Name</th>
        <th>Latitude</th>
        <th>Longitude</th>
        <th>Image</th>
    </tr>

    <%
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "system", "system");

            String sql = "SELECT user_id, user_name, latitude, longitude, photo FROM user_logs ORDER BY user_id";
            stmt = conn.createStatement();
            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                String uid = rs.getString("user_id");
                String uname = rs.getString("user_name");
                String lat = rs.getString("latitude");
                String lon = rs.getString("longitude");
                String imagePath = rs.getString("photo");
    %>
    <tr>
        <td><%= uid %></td>
        <td><%= uname %></td>
        <td><%= lat %></td>
        <td><%= lon %></td>
        <td>
            <img src="<%= imagePath %>" alt="User Image"/>
        </td>
    </tr>
    <%
            }
        } catch (Exception e) {
            out.println("<tr><td colspan='5' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
            e.printStackTrace(new java.io.PrintWriter(out));
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (stmt != null) stmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    %>
</table>
</body>
</html>

