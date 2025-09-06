<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Vizag Steel</title>
  <style>
    /* Reset some defaults */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    /* Body */
    body {
      font-family: Arial, Helvetica, sans-serif;
      line-height: 1.6;
      background-color: #f4f6f8;
      color: #333;
    }

    /* Header */
    .site-header {
      background: #003366;
      color: #fff;
      padding: 15px 20px;
      display: flex;
      align-items: center;
    }

    .site-header .logo {
      height: 60px;
      margin-right: 20px;
    }

    .site-header .title-text h2 {
      font-size: 1.5rem;
    }

    .site-header .title-text p {
      font-size: 0.9rem;
      opacity: 0.9;
    }

    /* Navigation */
    .navbar {
      background: #006699;
    }

    .navbar ul {
      list-style: none;
      display: flex;
      justify-content: center;
    }

    .navbar ul li {
      margin: 0 15px;
    }

    .navbar ul li a {
      display: block;
      color: #fff;
      text-decoration: none;
      padding: 12px 18px;
      transition: background 0.3s;
    }

    .navbar ul li a:hover {
      background: #004466;
      border-radius: 5px;
    }

    /* Hero Banner */
    .hero {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 40px 20px;
      background: linear-gradient(to right, #e6f2ff, #ffffff);
    }

    .hero-text h1 {
      font-size: 2rem;
      color: #003366;
    }

    .hero-text h2 {
      font-size: 1.4rem;
      margin-top: 10px;
      color: #006699;
    }

    .hero-text p {
      margin-top: 10px;
      font-style: italic;
      color: #444;
    }

    .hero-img img {
      max-width: 220px;
      height: auto;
    }

    /* Social Bar */
    .social-bar {
      position: fixed;
      top: 50%;
      right: 10px;
      transform: translateY(-50%);
      display: flex;
      flex-direction: column;
    }

    .social-bar a {
      background: #006699;
      color: #fff;
      text-decoration: none;
      margin: 5px 0;
      padding: 10px 12px;
      border-radius: 50%;
      text-align: center;
      font-weight: bold;
      transition: background 0.3s;
    }

    .social-bar a:hover {
      background: #003366;
    }

    /* Footer */
    footer {
      background: #003366;
      color: #fff;
      text-align: center;
      padding: 15px;
      margin-top: 30px;
    }
  </style>
</head>
<body>

  <!-- Header -->
  <header class="site-header">
    <div class="logo-title">
      <img src="img/logo.svg" alt="Vizag Steel Logo" class="logo">
      <div class="title-text">
        <h2>Rashtriya Ispat Nigam Limited</h2>
        <p>Visakhapatnam Steel Plant (A Govt. of India Enterprise)</p>
      </div>
    </div>
  </header>

  <!-- Navigation -->
  <nav class="navbar">
    <ul>
      <li><a href="index.jsp">Home</a></li>
      <li><a href="Geo Complaint Submission.jsp">Complaint</a></li>
      <li><a href="mechaniclogin.jsp">Mechanics</a></li>
      <li><a href="adminlogin.jsp">Admin</a></li>
      <li><a href="feedback.jsp">Feedback Form</a></li>
    </ul>
  </nav>

  <!-- Hero Banner -->
  <section class="hero">
    <div class="hero-text">
      <h1>#Vizag Steel Plant</h1>
      <h2>Rashtriya Ispat Nigam Limited (RINL)</h2>
      <p>A Navaratna company under the Ministry of Steel, Government of India. It is India's first shore-based integrated steel plant and one of the most advanced steel production facilities in the country. Located on the East coast of India, the plant is renowned for its high-quality long products and commitment to technological excellence.</p>
    </div>
    <div class="hero-img">
      <img src="img/pm.svg" alt="PM Modi">
    </div>
  </section>

  <!-- Social Buttons -->
  <aside class="social-bar">
    <a href="https://t.me/yovizag">T</a>
    <a href="https://www.vizagsteel.com/ptms/">I</a>
    <a href="https://www.youtube.com/@VizagSteelFamily">Y</a>
  </aside>

  <!-- Footer -->
  <footer>
    <p>Atma Nirbhar Bharat.</p>
  </footer>

</body>
</html>
