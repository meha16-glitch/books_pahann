<%-- 
    Document   : index
    Created on : 5 Aug 2025, 13:31:45
    Author     : Mathu
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" session="true" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Welcomehhhh</title>
    <style>
        body { font-family: Arial; background-color: #fffbe6; text-align: center; padding-top: 60px; }
        h2 { color: green; }
        a { padding: 10px 20px; background: red; color: white; text-decoration: none; border-radius: 5px; }
    </style>
</head>
<body>
    <h2>Welcome, <%= username %>!</h2>
    <p>This is your homepage after login.</p>
    <a href="logout.jsp">Logout</a>
</body>
</html>
