<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>

<html>
<head>
    <title>Assigned Tasks</title>
</head>
<body>

    <h2>Assigned Tasks</h2>
    <table border="1" cellpadding="10">
        <tr>
            <th>Assignment ID</th>
            <th>Mechanic ID</th>
            <th>Assigned At</th>
            <th>Photo</th> <!-- New Photo Column -->
        </tr>
        <c:forEach var="task" items="${assignments}">
            <tr>
                <td><c:out value="${task.id}" /></td>
                <td><c:out value="${task.empId}" /></td>
                <td><c:out value="${task.assignedAt}" /></td>
                <td>
                    <img src="PhotoServlet?task_id=${task.id}" alt="No Image" width="100" height="100" onerror="this.src='default.png';">
                </td>
            </tr>
        </c:forEach>
    </table>

</body>
</html>
