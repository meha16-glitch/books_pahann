<%-- 
    Document   : signup
    Created on : 5 Aug 2025, 13:32:08
    Author     : Mathu
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Signup - Bookshop</title>
    <style>
        body { font-family: Arial;
               background-color: #f2f2f2;
               text-align: center; 
               padding-top: 50px;  
        }
        
        form { display: inline-block;
               
               padding: 20px;
               background: white;
               border-radius: 10px;
               box-shadow: 0 0 10px #ccc; }
        
        input { margin: 10px 0;
                padding: 10px;
                width: 250px; 
                border: 1px solid #ccc; 
                border-radius: 5px; }
        button { padding: 10px 20px; 
                 background: green; 
                 color: white; 
                 border: none; 
                 border-radius:5px; 
                 cursor: pointer; }
        
    </style>
</head>
<body>
   
    <h2>Signup</h2>
    <form action="SignupServlet" method="post">
        <input type="text" name="name" placeholder="Full Name" required><br>
        <input type="text" name="email" placeholder="Email" required><br>
        <input type="text" name="username" placeholder="Username" required><br>
        <input type="password" name="password" placeholder="Password" required><br>
        <button type="submit">Register</button><br>
        <a href="login.jsp">Already have an account? Login</a>
   
    </form>
</body>
</html>
