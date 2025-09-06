<%-- 
    Document   : adminlogout
    Created on : 11 Jun, 2025, 5:13:19 PM
    Author     : Pragya Karnean
--%>

<%
    session.invalidate(); // Clear session
    response.sendRedirect("adminlogin.jsp"); // Redirect to login
%>