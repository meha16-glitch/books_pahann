<%-- 
    Document   : logout
    Created on : 5 Aug 2025, 13:36:56
    Author     : Mathu
--%>

<%@ page import="jakarta.servlet.http.*,jakarta.servlet.*" %>
<%
    session.invalidate();
    response.sendRedirect("login.jsp");
%>
