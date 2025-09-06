<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Feedback Saved</title>
</head>
<body>
<%
    String name = request.getParameter("user_name");
    String feedback = request.getParameter("feedback_text");

    try {
        Class.forName("oracle.jdbc.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:xe", "system", "system"); // update if needed

        // feedback_id will be filled automatically by trigger
        String query = "INSERT INTO user_feedback (user_name, feedback_text) VALUES (?, ?)";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, name);
        ps.setString(2, feedback);

        int rows = ps.executeUpdate();
        if (rows > 0) {
            out.println("<h2>✅ Thank you! Your feedback has been submitted.</h2>");
        } else {
            out.println("<h2 style='color:red;'>❌ Failed to save feedback.</h2>");
        }

        ps.close();
        con.close();

    } catch (Exception e) {
        e.printStackTrace();
        out.println("<h2 style='color:red;'>Error: " + e.getMessage() + "</h2>");
    }
%>
<a href="viewfeedback.jsp">View Feedback</a>
</body>
</html>


