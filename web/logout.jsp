<%-- 
    Document   : logout
    Created on : 11 Jun, 2025, 4:16:22 PM
    Author     : Pragya Karnean
--%>

<%-- logout.jsp --%>
<%
    session.invalidate();
    response.sendRedirect("mechaniclogin.jsp");
%>
