<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Admin Login</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

    body {
      margin: 0;
      padding: 0;
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(135deg, #667eea, #764ba2);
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
      border-color: #764ba2;
    }

    button {
      width: 100%;
      padding: 12px;
      background: #764ba2;
      border: none;
      border-radius: 6px;
      color: white;
      font-weight: 600;
      font-size: 16px;
      cursor: pointer;
      transition: background-color 0.3s ease;
    }

    button:hover {
      background: #5a367a;
    }

    #result {
      margin-top: 15px;
      font-weight: 600;
      min-height: 22px;
    }
  </style>

  <script>
    function checkAdminLogin() {
        var uname = document.getElementById("username").value.trim();
        var pass = document.getElementById("password").value.trim();
        if(uname === "" || pass === "") {
            document.getElementById("result").innerHTML = "<span style='color:red;'>Please enter both username and password.</span>";
            return;
        }
        var xhr = new XMLHttpRequest();
        xhr.open("POST", "checkadmin.jsp", true);
        xhr.setRequestHeader("Content-type", "application/x-www-form-urlencoded");
        xhr.onreadystatechange = function () {
            if (xhr.readyState === 4 && xhr.status === 200) {
                document.getElementById("result").innerHTML = xhr.responseText;
                if (xhr.responseText.includes("?")) {
                    setTimeout(function() {
                        window.location.href = "adminpanel.jsp";
                    }, 1000); // slight delay so user can see message
                }
            }
        };
        xhr.send("username=" + encodeURIComponent(uname) + "&password=" + encodeURIComponent(pass));
    }
  </script>
</head>

<body>
  <c:if test="${not empty param.message}">
    <div style="color: green; font-weight: bold; text-align: center; margin-bottom: 20px;">
      <c:out value="${param.message}" />
    </div>
  </c:if>

  <div class="login-container">
    <h2>Admin Login</h2>
    <input type="text" id="username" placeholder="Username" autocomplete="off" />
    <input type="password" id="password" placeholder="Password" autocomplete="off" />
    <button onclick="checkAdminLogin()">Login</button>
    <div id="result"></div>
  </div>
</body>

</html>


