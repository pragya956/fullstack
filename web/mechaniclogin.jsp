<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Mechanic Login</title>
<style>
  @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

  body {
    margin: 0;
    padding: 0;
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #43cea2, #185a9d);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
  }

  .login-container {
    background: white;
    padding: 40px 50px;
    border-radius: 12px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.15);
    width: 350px;
    text-align: center;
  }

  h2 {
    margin-bottom: 25px;
    font-weight: 600;
    color: #333;
  }

  input[type="text"], input[type="password"] {
    width: 100%;
    padding: 12px 15px;
    margin: 10px 0 20px;
    border: 1.8px solid #ddd;
    border-radius: 6px;
    font-size: 16px;
    transition: border-color 0.3s;
  }

  input[type="text"]:focus, input[type="password"]:focus {
    outline: none;
    border-color: #185a9d;
  }

  button {
    width: 100%;
    padding: 12px;
    background: #185a9d;
    border: none;
    border-radius: 6px;
    color: white;
    font-weight: 600;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s ease;
  }

  button:hover {
    background: #124c84;
  }

  #result {
    margin-top: 15px;
    font-weight: 600;
    min-height: 22px;
  }
</style>
</head>
<body>
<%
    String message = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "system");
            String sql = "SELECT * FROM mechanics WHERE username = ? AND password = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                session.setAttribute("emp_id", rs.getInt("emp_id"));
                session.setAttribute("mechanic_name", rs.getString("name"));
                response.sendRedirect("mechanicpanel.jsp");
                return;
            } else {
                message = "Invalid username or password.";
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            message = "Error: " + e.getMessage();
        }
    }
%>

  <div class="login-container">
    <h2>Mechanic Login</h2>
    <form method="post" action="mechaniclogin.jsp">
      <input type="text" name="username" placeholder="Username" autocomplete="off" />
      <input type="password" name="password" placeholder="Password" autocomplete="off" />
      <button type="submit">Login</button>
    </form>
    <div id="result" style="color:red;"><%= message %></div>
  </div>
</body>
</html>
