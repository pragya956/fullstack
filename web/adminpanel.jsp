<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Panel</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

        body {
            font-family: 'Poppins', sans-serif;
            background: #f0f2f5;
            margin: 0;
            padding: 0;
        }

        .header {
            background: #764ba2;
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h2 {
            margin: 0;
        }

        .logout-btn {
            background: white;
            color: #764ba2;
            padding: 10px 20px;
            border: none;
            font-weight: bold;
            border-radius: 5px;
            cursor: pointer;
        }

        .container {
            margin: 30px auto;
            width: 90%;
            max-width: 1000px;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            padding: 12px 15px;
            border-bottom: 1px solid #ddd;
            text-align: center;
        }

        th {
            background: #764ba2;
            color: white;
        }

        .assign-btn {
            background-color: #28a745;
            color: white;
            padding: 8px 14px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
            cursor: pointer;
        }

        .assign-btn:hover {
            background-color: #218838;
        }

        .no-tasks {
            text-align: center;
            padding: 20px;
            color: gray;
            font-style: italic;
        }
    </style>
</head>
<body>

<div class="header">
    <h2>Admin Panel</h2>
    <form action="adminlogout.jsp" method="post">
        <button type="submit" class="logout-btn">Logout</button>
    </form>
</div>

<div class="container">
    <h3>All Tasks</h3>

<div style="text-align: right; margin-bottom: 10px;">
    <a href="adminfeedback.jsp">
        <button type="button" style="background-color:#007bff; color:white; padding:10px 16px; border:none; border-radius:6px; font-weight:bold; cursor:pointer;">
            Feedback Check
        </button>
    </a>
</div>


    <%
        boolean hasTasks = false;
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "system");

            String query = "SELECT * FROM task_assignment ORDER BY assigned_time DESC";
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                hasTasks = true;
    %>
        <table>
            <tr>
                <th>Task ID</th>
                <th>Employee ID</th>
                <th>Task Status</th>
                <th>Assigned Time</th>
                <th>Action</th>
            </tr>
    <%
                do {
    %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getInt("emp_id") %></td>
                <td><%= rs.getString("task_status") %></td>
                <td><%= rs.getTimestamp("assigned_time") %></td>
                <td>
                    <form action="assign.jsp" method="get">
                        <input type="hidden" name="taskId" value="<%= rs.getInt("id") %>" />
                        <input type="hidden" name="empId" value="<%= rs.getInt("emp_id") %>" />
                        <button type="submit" class="assign-btn">Assign</button>
                    </form>
                </td>
            </tr>
    <%
                } while(rs.next());
    %>
        </table>
    <%
            }
            rs.close();
            ps.close();
            con.close();
        } catch(Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }

        if (!hasTasks) {
    %>
        <p class="no-tasks">No tasks found.</p>
    <%
        }
    %>
</div>

</body>
</html>

