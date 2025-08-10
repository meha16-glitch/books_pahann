<%-- 
    Document   : home
    Created on : 5 Aug 2025, 13:39:28
    Author     : Mathu
--%>

<%@ page import="java.sql.*,java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%

    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");  // Unauthenticated
        return;
    }

    String role = (String) session.getAttribute("role");
    if ("admin".equals(role)) {
        response.sendRedirect("admin_dashboard.jsp");  // Admin redirect
        return;
    } else if ("staff".equals(role)) {
        response.sendRedirect("staff_dashboard.jsp");  // Staff redirect
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home - Bookstore</title>
    <style>
        body {
            background-color: #f9f9f9;
            font-family: Arial, sans-serif;
            text-align: center;
        }
        .book-card {
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
            display: inline-block;
            margin: 20px;
            padding: 15px;
            width: 180px;
        }
        img {
            width: 150px;
            height: 200px;
            object-fit: cover;
        }
        .btn {
            background-color: green;
            color: white;
            padding: 8px 15px;
            border: none;
            margin-top: 10px;
            cursor: pointer;
            border-radius: 5px;
        }
         .navbar {
            background-color: #333;
            overflow: hidden;
            padding: 12px 0;
        }
        .navbar a {
            color: white;
            text-decoration: none;
            padding: 12px 18px;
            display: inline-block;
            font-weight: bold;
        }
        .navbar a:hover {
            background-color: #575757;
        }
        .navbar span {
            float: right;
            color: lightgray;
            padding-right: 20px;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <a href="home.jsp">🏠Home</a>
        <a href="about.jsp">📖 About</a>
        <a href="cart.jsp">🛒 Cart</a>
        <a href="logout.jsp">🔓 Logout</a>      
    
</div>

        <span>Welcome, <%= session.getAttribute("username") %></span>
    </div>
    <h2>Available Books</h2>

    <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_books", "root", "");
            PreparedStatement ps = con.prepareStatement("SELECT * FROM books");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
    %>
        <div class="book-card">
            <img src="images/<%= rs.getString("image") %>" alt="Book Image">
            <h4><%= rs.getString("title") %></h4>
            <p><%= rs.getString("author") %></p>
            <p>Rs. <%= rs.getString("price") %></p>
                
           <form action="CartServlet" method="post">
    <input type="hidden" name="bookId" value="<%= rs.getInt("id") %>">
    <input type="hidden" name="title" value="<%= rs.getString("title") %>">
    <input type="hidden" name="price" value="<%= rs.getString("price") %>">
    <button type="submit" class="btn">Add to Cart</button>
    
</form>

  
            
        </div>
    <%
            }
            con.close();
        } catch(Exception e) {
            out.println("Error: " + e.getMessage());
        }
    %>
</body>
</html>
