<!-- showassign.jsp -->
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Show Mechanics</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #8360c3, #2ebf91);
            margin: 0;
            padding: 0;
        }
        .header-buttons {
            display: flex;
            justify-content: space-between;
            padding: 20px;
        }
        .btn {
            background-color: #7e57c2;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            text-decoration: none;
            font-weight: 600;
            transition: background-color 0.3s ease;
        }
        .btn:hover {
            background-color: #5e35b1;
        }
        .btn.logout {
            background-color: #e53935;
        }
        .container {
            background-color: #ffffff;
            max-width: 1000px;
            margin: 40px auto;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 12px 24px rgba(0, 0, 0, 0.15);
        }
        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #5e2c82;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        th, td {
            padding: 14px;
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
            background-color: #7e57c2;
            border: none;
            color: white;
            padding: 8px 16px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }
        button:hover {
            background-color: #5e35b1;
        }
    </style>
</head>
<body>
    <div class="header-buttons">
        <a href="assignpage" class="btn">Assign Task</a>
        <a href="adminpanel.jsp" class="btn logout">Logout</a>
    </div>

    <div class="container">
        <h2>Mechanic List</h2>
        <table>
            <tr>
                <th>Employee ID</th>
                <th>Name</th>
                <th>Phone Number</th>
                <th>Action</th>
            </tr>
            <c:forEach var="mechanic" items="${mechanics}">
                <tr>
                    <td>${mechanic.empId}</td>
                    <td>${mechanic.name}</td>
                    <td>${mechanic.phone}</td>
                    <td>
                        <form action="AssignTaskServlet" method="post">
                            <input type="hidden" name="empId" value="${mechanic.empId}" />
                            <input type="text" name="taskName" placeholder="Enter task..." required />
                            <button type="submit">OK</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </div>
</body>
</html>


