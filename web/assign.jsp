<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String taskId = request.getParameter("taskId");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Assign Mechanic</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #8360c3, #2ebf91);
            margin: 0;
            padding: 0;
        }
        .container {
            background: #fff;
            margin: 50px auto;
            padding: 30px;
            border-radius: 12px;
            max-width: 900px;
            box-shadow: 0 0 10px rgba(0,0,0,0.2);
        }
        h2 {
            text-align: center;
            color: #5e2c82;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }
        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #6a1b9a;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        button {
            background-color: #6a1b9a;
            color: white;
            padding: 8px 14px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }
        button:hover {
            background-color: #4a148c;
        }
        .back-button {
            margin-top: 20px;
            display: inline-block;
            background-color: #f44336;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Assign Task ID <%= taskId %> to Mechanic</h2>

    <%
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "system");
            PreparedStatement ps = con.prepareStatement("SELECT emp_id, name, phone_number FROM mechanics");
            ResultSet rs = ps.executeQuery();
    %>

    <table>
        <tr>
            <th>Employee ID</th>
            <th>Name</th>
            <th>Phone Number</th>
            <th>Action</th>
        </tr>

        <%
            while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("emp_id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("phone_number") %></td>
            <td>
                <form action="AssignTaskServlet" method="post">
                    <input type="hidden" name="taskId" value="<%= taskId %>" />
                    <input type="hidden" name="empId" value="<%= rs.getInt("emp_id") %>" />
                    <input type="hidden" name="taskName" value="Assigned" />
                    <button type="submit">OK</button>
                </form>
            </td>
        </tr>
        <%
            }
            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    %>
    </table>

    <form action="adminpanel.jsp" method="get">
        <button class="back-button" type="submit">← Back to Admin Panel</button>
    </form>
</div>

</body>
</html>

