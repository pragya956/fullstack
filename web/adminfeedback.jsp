<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin - User Feedback</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f5f7fa;
            margin: 0;
            padding: 0;
        }
        .header {
            background: #333;
            color: white;
            padding: 15px;
            text-align: center;
        }
        .container {
            margin: 30px auto;
            width: 90%;
            max-width: 900px;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #444;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: center;
        }
        th {
            background-color: #764ba2;
            color: white;
        }
        .links {
            text-align: center;
            margin-top: 20px;
        }
        .links a {
            margin: 0 10px;
            color: #764ba2;
            font-weight: bold;
            text-decoration: none;
        }
    </style>
</head>
<body>

<div class="header">
    <h2>Admin Feedback Viewer</h2>
</div>

<div class="container">
    <h2>User Feedback Submissions</h2>
    <%
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "system", "system");

            // ? Use actual column names (feedback_text + submitted_at)
            String query = "SELECT feedback_id, user_name, feedback_text, submitted_at FROM user_feedback ORDER BY submitted_at DESC";
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
    %>
        <table>
            <tr>
                <th>Feedback ID</th>
                <th>User Name</th>
                <th>Feedback</th>
                <th>Submitted Time</th>
            </tr>
    <%
                do {
    %>
            <tr>
                <td><%= rs.getInt("feedback_id") %></td>
                <td><%= rs.getString("user_name") %></td>
                <td><%= rs.getString("feedback_text") %></td>
                <td><%= rs.getTimestamp("submitted_at") %></td>
            </tr>
    <%
                } while(rs.next());
    %>
        </table>
    <%
            } else {
                out.println("<p>No feedback found.</p>");
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    %>

    <div class="links">
        <!-- ? Link back to normal user feedback page -->
        <a href="adminpanel.jsp"> Home</a>
    </div>
</div>

</body>
</html>

