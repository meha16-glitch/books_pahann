<%-- 
    Document   : login
    Created on : 5 Aug 2025, 13:32:47
    Author     : Mathu
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <style>
        body {
            margin: 0;
        font-family: Arial, sans-serif;
        background-image: url("images/bg4.jpg"); 
        background-size: cover;       
        background-position: center;   
        background-repeat: no-repeat;  
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;

           
        }
        .login-box {
            background: white;
            padding: 50px;
            border-radius: 10px;
            display: inline-block;
            box-shadow: 0px 2px 10px rgba(0,0,0,0.2);
        }
        input[type="text"], input[type="password"] {
            width: 250px;
            padding: 10px;
            margin: 10px 0;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        input[type="submit"] {
            background-color: #4CAF50;
            border: none;
            padding: 10px 20px;
            color: white;
            border-radius: 5px;
            cursor: pointer;
        }
        .error {
            color: red;
        }
    </style>
</head>
<body>
    <div class="login-box">
        <h2>Login</h2>
        <form method="post" action="LoginServlet">
            <input type="text" name="username" placeholder="Username" required><br>
            <input type="password" name="password" placeholder="Password" required><br>
            <input type="submit" value="Login">
        </form>
        <div style="margin-top: 10px;">
            <p><a href="forgot_password.jsp">Forgot Password</a></p>

    <a href="signup.jsp" style="color: purple; text-decoration: underline;">New user? Signup here</a>
</div>


        <% if (request.getParameter("error") != null) { %>
            <p class="error">Invalid username or password</p>
        <% } %>
    </div>
</body>
</html>

