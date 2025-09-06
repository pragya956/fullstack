<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Feedback</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f2f5; }
        h2 { text-align: center; margin-top: 20px; }
        table {
            border-collapse: collapse; width: 80%; margin: 20px auto;
            background: white; box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        th, td { border: 1px solid #999; padding: 10px; text-align: left; }
        th { background: #185a9d; color: white; }
        tr:nth-child(even) { background: #f9f9f9; }
        .back-link { display: block; text-align: center; margin-top: 20px; font-weight: bold; color: #185a9d; text-decoration: none; }
    </style>
</head>
<body>
    <h2>All User Feedback</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>User Name</th>
            <th>Feedback</th>
            <th>Submitted At</th>
        </tr>
<%
    try {
        Class.forName("oracle.jdbc.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:xe", "system", "system"); // change user/pass if needed

        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery(
            "SELECT feedback_id, user_name, feedback_text, submitted_at " +
            "FROM user_feedback ORDER BY submitted_at DESC");

        while (rs.next()) {
%>
        <tr>
            <td><%= rs.getInt("feedback_id") %></td>
            <td><%= rs.getString("user_name") %></td>
            <td><%= rs.getString("feedback_text") %></td>
            <td><%= rs.getTimestamp("submitted_at") %></td>
        </tr>
<%
        }

        rs.close();
        st.close();
        con.close();
    } catch (Exception e) {
        out.println("<tr><td colspan='4' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
    }
%>
    </table>
    <a href="feedback.jsp" class="back-link">⬅ Back to Feedback Form</a>
</body>
</html>

