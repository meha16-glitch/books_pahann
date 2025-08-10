<%-- 
    Document   : forgot_password
    Created on : 5 Aug 2025, 18:49:02
    Author     : Mathu
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Forgot Password</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f4f4f4;
            padding: 40px;
            text-align: center;
        }
        .form-box {
            background: white;
            padding: 25px;
            width: 300px;
            margin: auto;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
        }
        input {
            padding: 10px;
            width: 90%;
            margin: 10px 0;
        }
        .btn {
            background-color: green;
            color: white;
            border: none;
            padding: 10px 15px;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <div class="form-box">
        <h2>Forgot Password</h2>
        <form method="post" action="ForgotPasswordServlet">
            <input type="text" name="username" placeholder="Enter your username" required><br>
            <button class="btn" type="submit">Recover Password</button>
        </form>
    </div>
</body>
</html>
