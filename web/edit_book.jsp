<%-- 
    Document   : edit_book
    Created on : 5 Aug 2025, 13:41:46
    Author     : Mathu
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%
    int bookId = Integer.parseInt(request.getParameter("id"));
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_books", "root", "");
    PreparedStatement ps = con.prepareStatement("SELECT * FROM books WHERE id=?");
    ps.setInt(1, bookId);
    ResultSet rs = ps.executeQuery();
    rs.next();
%>
<html>
<head>
    <title>Edit Book</title>
    <style>
        body { font-family: Arial; background-color: #f2f2f2; text-align: center; padding-top: 50px; }
        form {
            display: inline-block; background: white; padding: 20px;
            border-radius: 10px; box-shadow: 0 0 10px #ccc;
        }
        input, select {
            width: 300px; padding: 10px; margin: 10px 0;
            border: 1px solid #ccc; border-radius: 5px;
        }
        button {
            padding: 10px 20px; background: blue;
            color: white; border: none; border-radius: 5px;
        }
    </style>
</head>
<body>
    <h2>Edit Book</h2>
    <form action="BookServlet" method="post">
        <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
        <input type="text" name="title" value="<%= rs.getString("title") %>" required>
        <input type="text" name="author" value="<%= rs.getString("author") %>" required>
        <input type="number" name="price" value="<%= rs.getInt("price") %>" required>
        <input type="text" name="category" value="<%= rs.getString("category") %>" required>
        <input type="text" name="image" value="<%= rs.getString("image") %>" required>
        <button type="submit" name="action" value="update">Update Book</button>
    </form>
</body>
</html>

