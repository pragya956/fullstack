<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    Integer empId = (Integer) session.getAttribute("emp_id");
    String mechanicName = (String) session.getAttribute("mechanic_name");

    if (empId == null || mechanicName == null) {
        response.sendRedirect("mechaniclogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mechanic Panel</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f0f2f5;
            padding: 20px;
        }
        .container {
            background: white;
            padding: 25px;
            border-radius: 8px;
            max-width: 1000px;
            margin: auto;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        h2 {
            margin-top: 0;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            border: 1px solid #aaa;
            padding: 10px;
            text-align: center;
        }
        th {
            background: #764ba2;
            color: white;
        }
        .logout-btn {
            float: right;
            padding: 8px 15px;
            background: #e74c3c;
            color: white;
            border: none;
            border-radius: 5px;
            text-decoration: none;
        }
        .complete-btn {
            padding: 6px 12px;
            background: #2ecc71;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .complete-btn:disabled {
            background: #ccc;
            cursor: not-allowed;
        }
        img.task-photo {
            max-width: 100px;
            max-height: 100px;
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <div class="container">
        <a href="logout.jsp" class="logout-btn">Logout</a>
        <h2>Welcome, <%= mechanicName %> (ID: <%= empId %>)</h2>

        <h3>Your Assigned Tasks</h3>
        <table>
            <tr>
                <th>Task ID</th>
                <th>Status</th>
                <th>Assigned Time</th>
                <th>Photo</th>
                <th>Action</th>
            </tr>

            <%
                try {
                    Class.forName("oracle.jdbc.driver.OracleDriver");
                    Connection con = DriverManager.getConnection(
                        "jdbc:oracle:thin:@localhost:1521:xe", "system", "system");

                    String sql = "SELECT id, task_status, assigned_time FROM task_assignment WHERE emp_id = ?";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setInt(1, empId);
                    ResultSet rs = ps.executeQuery();

                    while (rs.next()) {
                        int taskId = rs.getInt("id");
                        String status = rs.getString("task_status");
                        Timestamp time = rs.getTimestamp("assigned_time");
            %>
                <tr>
                    <td><%= taskId %></td>
                    <td><%= status %></td>
                    <td><%= time %></td>
                    <td>
                        <img class="task-photo" src="taskImage?taskId=<%= taskId %>" alt="No Image" />
                    </td>
                    <td>
                        <% if ("Assigned".equalsIgnoreCase(status)) { %>
                            <form action="markTaskComplete" method="post" style="margin:0;">
                                <input type="hidden" name="taskId" value="<%= taskId %>" />
                                <button type="submit" class="complete-btn">Mark Complete</button>
                            </form>
                        <% } else { %>
                            <span style="color: green;">Completed</span>
                        <% } %>
                    </td>
                </tr>
            <%
                    }

                    rs.close();
                    ps.close();
                    con.close();
                } catch (Exception e) {
                    out.println("<tr><td colspan='5' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
                }
            %>
        </table>
    </div>
</body>
</html>
