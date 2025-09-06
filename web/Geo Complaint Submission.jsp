<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Geo Complaint Submission</title>

  <!-- Font -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

  <!-- Styles -->
  <style>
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

    .container {
      background: white;
      padding: 40px;
      border-radius: 12px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
      width: 450px;
      max-height: 95vh;
      overflow-y: auto;
      text-align: center;
    }

    h2 {
      margin-bottom: 20px;
      color: #333;
    }

    input, textarea, button, select {
      width: 100%;
      padding: 12px;
      margin: 10px 0;
      border-radius: 6px;
      border: 1.8px solid #ccc;
      font-size: 16px;
    }

    input:focus, textarea:focus, select:focus {
      outline: none;
      border-color: #764ba2;
    }

    button {
      background: #764ba2;
      color: white;
      font-weight: 600;
      border: none;
      cursor: pointer;
      transition: background 0.3s;
    }

    button:hover {
      background: #5a3b90;
    }

    #result {
      margin-top: 15px;
      min-height: 20px;
      font-weight: 500;
    }

    #map iframe {
      margin-top: 15px;
      border-radius: 10px;
    }

    #uploadForm {
      margin-top: 20px;
      display: none;
      text-align: left;
    }

    label {
      font-weight: 500;
      text-align: left;
      display: block;
      margin-top: 10px;
      color: #444;
    }
  </style>

  <!-- Script -->
  <script>
    function checkUser() {
      var userId = document.getElementById("uid").value;
      var userName = document.getElementById("uname").value;

      if (userId === "" || userName === "") {
        alert("Please enter User ID and User Name");
        return;
      }

      var xhr = new XMLHttpRequest();
      xhr.onreadystatechange = function () {
        if (xhr.readyState === 4 && xhr.status === 200) {
          document.getElementById("result").innerHTML = xhr.responseText;

          if (xhr.responseText.includes("User found")) {
            getLocation();
            document.getElementById("loginform").style.display = "none";
            document.getElementById("uploadForm").style.display = "block";
          } else {
            document.getElementById("uploadForm").style.display = "none";
            document.getElementById("map").innerHTML = "";
          }
        }
      };
      xhr.open("GET", "check_user.jsp?uid=" + userId + "&uname=" + userName + "&ajax=true", true);
      xhr.send();
    }

    function getLocation() {
      if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition(showMap);
      } else {
        document.getElementById("map").innerHTML = "Geolocation not supported.";
      }
    }

    function showMap(position) {
      var lat = position.coords.latitude;
      var lon = position.coords.longitude;

      document.getElementById("lat").value = lat;
      document.getElementById("lon").value = lon;

      var iframe = "<iframe width='100%' height='170' frameborder='0' style='border:0'" +
                   " src='https://maps.google.com/maps?q=" + lat + "," + lon +
                   "&hl=en&z=14&output=embed' allowfullscreen></iframe>";

      document.getElementById("map").innerHTML = iframe;
      fillHiddenFields();
    }

    function fillHiddenFields() {
      document.getElementById("uidHidden").value = document.getElementById("uid").value;
      document.getElementById("unameHidden").value = document.getElementById("uname").value;
    }
  </script>
</head>

<body>
  <div class="container">
    <div id="loginform">
      <h2>Geo Complaint Submission</h2>
      <label for="uid">User ID</label>
      <input type="text" id="uid" placeholder="Enter User ID" />

      <label for="uname">User Name</label>
      <input type="text" id="uname" placeholder="Enter User Name" />

      <button onclick="checkUser()">Check User</button>
      <div id="result"></div>
    </div>

    <form id="uploadForm" action="upload.jsp" method="post" enctype="multipart/form-data">
      <div id="map"></div>

      <!-- Hidden fields -->
      <input type="hidden" name="uid" id="uidHidden">
      <input type="hidden" name="uname" id="unameHidden">
      <input type="hidden" name="lat" id="lat">
      <input type="hidden" name="lon" id="lon">

      <!-- New fields -->
      <label for="fullname">Full Name</label>
      <input type="text" name="fullname" id="fullname" placeholder="Enter Full Name" required />

      <label for="email">Email</label>
      <input type="email" name="email" id="email" placeholder="Enter Email" required />

      <label for="dept">Department</label>
      <select name="dept" id="dept" required>
        <option value="">Select Department</option>
        <option value="Electrical">Electrical</option>
        <option value="Mechanical">Mechanical</option>
        <option value="Civil">Civil</option>
        <option value="IT">IT</option>
        <option value="Other">Other</option>
      </select>

      <label for="desc">Complaint Description</label>
      <textarea name="description" id="desc" rows="4" placeholder="Enter Complaint Description" required></textarea>

      <label>Select Image to Upload:</label>
      <input type="file" name="image" required />

      <button type="submit">Submit Complaint</button>
    </form>
  </div>
</body>
</html>



