<%-- 
    Document   : updatetaskdetails
    Created on : 12 Jun, 2025, 11:12:36 AM
    Author     : Pragya Karnean
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Task Location & Image</title>
</head>
<body>
    <h2>Update Task Info</h2>
    <form action="UpdateTaskDetailsServlet" method="post" enctype="multipart/form-data">
        <input type="hidden" name="taskId" value="${param.taskId}" />

        <label>Latitude:</label>
        <input type="text" name="latitude" required /><br><br>

        <label>Longitude:</label>
        <input type="text" name="longitude" required /><br><br>

        <label>Upload Photo:</label>
        <input type="file" name="photo" accept="image/*" required /><br><br>

        <button type="submit">Update Task</button>
    </form>
</body>
</html>

