<%-- 
    Document   : admin_dashboard
    Created on : 5 Aug 2025, 13:41:15
    Author     : Mathu
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" session="true" %>
<%@ page import="java.sql.*" %>
<%
    String adminUser = (String) session.getAttribute("username");
    if (adminUser == null || !adminUser.equals("admin")) {
        response.sendRedirect("login.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body { font-family: Arial; background-color: #eef2f3; }
        h2 { text-align: center; margin-top: 20px; }
        .container { display: flex; justify-content: space-around; flex-wrap: wrap; margin: 20px; }
        .form-box, .table-box {
            background: white;
            padding: 20px;
            border-radius: 10px;
            width: 45%;
            box-shadow: 0 0 10px #ccc;
        }
        input, select {
            width: 100%;
            margin-bottom: 10px;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        button {
            padding: 10px;
            background: green;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        th, td {
            border: 1px solid #aaa;
            padding: 8px;
            text-align: center;
        }
        th {
            background: #333;
            color: white;
        }
        a.edit, a.delete {
            padding: 5px 10px;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        a.edit { background: orange; }
        a.delete { background: red; }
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
       
        <a href="logout.jsp">🔓 Logout</a>      
    
</div>


<h2>📘 Admin - Manage Books</h2>


<div class="container">

    <!-- Book Add Form -->
    <div class="form-box">
        <h3>Add New Book</h3>
        <form action="BookServlet" method="post">
            <input type="text" name="title" placeholder="Book Title" required>
            <input type="text" name="author" placeholder="Author" required>
            <input type="number" name="price" placeholder="Price" required>
            <select name="category" required>
                <option value="">Select Category</option>
                <option>Fiction</option>
                <option>Science</option>
                <option>Kids</option>
            </select>
            <input type="text" name="image" placeholder="Image Path (e.g., images/book.jpg)" required>
            <button type="submit" name="action" value="add">Add Book</button>
        </form>
    </div>

    <!-- Book Table -->
    <div class="table-box">
        <h3>All Books</h3>
        <table>
            <tr>
                <th>ID</th><th>Title</th><th>Author</th><th>Price</th><th>Category</th><th>Actions</th>
            </tr>
            <%
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_books", "root", "");
                PreparedStatement ps = con.prepareStatement("SELECT * FROM books");
                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("title") %></td>
                <td><%= rs.getString("author") %></td>
                <td>Rs. <%= rs.getInt("price") %></td>
                <td><%= rs.getString("category") %></td>
                <td>
                    <a href="edit_book.jsp?id=<%= rs.getInt("id") %>" class="edit">Edit</a>
                    <a href="BookServlet?action=delete&id=<%= rs.getInt("id") %>" class="delete">Delete</a>
                    
                </td>
            </tr>
            <% } %>
        </table>
    </div>

</div>
</body>
</html>
