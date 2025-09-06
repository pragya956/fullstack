<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Feedback Form</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f2f5; }
        .container {
            width: 400px; margin: 50px auto; padding: 20px;
            background: white; box-shadow: 0 0 10px rgba(0,0,0,0.1); border-radius: 10px;
        }
        h2 { text-align: center; color: #185a9d; }
        label { font-weight: bold; display: block; margin-top: 10px; }
        input, textarea {
            width: 100%; padding: 8px; margin-top: 5px; border: 1px solid #ccc; border-radius: 5px;
        }
        button {
            margin-top: 15px; padding: 10px; width: 100%;
            background: #185a9d; color: white; border: none; border-radius: 5px; cursor: pointer;
        }
        button:hover { background: #0f3d6d; }
        .links { text-align: center; margin-top: 15px; }
        .links a { color: #185a9d; text-decoration: none; font-weight: bold; }
    </style>
</head>
<body>
<div class="container">
    <h2>Submit Feedback</h2>
    <form action="savefeedback.jsp" method="post">
        <label for="user_name">Your Name:</label>
        <input type="text" id="user_name" name="user_name" required>

        <label for="feedback_text">Your Feedback:</label>
        <textarea id="feedback_text" name="feedback_text" rows="5" required></textarea>

        <button type="submit">Submit Feedback</button>
    </form>

    <div class="links">
        <a href="viewfeedback.jsp">📋 View All Feedback</a>
    </div>
</div>
</body>
</html>
