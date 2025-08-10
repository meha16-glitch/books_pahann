<%-- 
    Document   : staff_dashboard
    Created on : 5 Aug 2025, 13:42:55
    Author     : Mathu
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" session="true" %>
<%@ page import="java.sql.*" %>
<%
    String staffUser = (String) session.getAttribute("username");
    if (staffUser == null || staffUser.equals("admin")) {
        response.sendRedirect("login.jsp");
    }

    String message = request.getParameter("msg");
    String editId = request.getParameter("edit");
    String editBookId = "";
    String editQuantity = "";

    if (editId != null) {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection editCon = DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_books", "root", "");
        PreparedStatement editPs = editCon.prepareStatement("SELECT * FROM sales WHERE id=?");
        editPs.setInt(1, Integer.parseInt(editId));
        ResultSet editRs = editPs.executeQuery();
        if (editRs.next()) {
            editBookId = editRs.getString("book_id");
            editQuantity = editRs.getString("quantity");
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    
    <title>Staff Dashboard</title>
    <style>
        body { font-family: Arial; background-color: #f1f1f1; }
        h2 { text-align: center; margin-top: 20px; }
        .container { width: 90%; margin: auto; display: flex; justify-content: space-between; flex-wrap: wrap; }
        .box {
            background: white;
            width: 48%;
            padding: 20px;
            margin-top: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px #aaa;
        }
        input, select {
            width: 100%; padding: 10px;
            margin-bottom: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        button {
            padding: 10px;
            background: green;
            color: white;
            border: none;
            border-radius: 5px;
        }
        table {
            width: 100%; margin-top: 10px;
            border-collapse: collapse;
        }
        th, td {
            border: 1px solid #999;
            padding: 10px;
            text-align: center;
        }
        th {
            background-color: #555;
            color: white;
        }
        a.del {
            background: red;
            padding: 5px 10px;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        a.edit {
            background: orange;
            padding: 5px 10px;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin-left: 5px;
        }
        .msg { padding: 10px; color: green; font-weight: bold; }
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

<h2>📦 Staff - Sales Transaction Control</h2>


<% if (message != null) { %>
    <div class="msg" style="text-align: center;"><%= message %></div>
<% } %>

<div class="container">

    <!-- Enter/Edit Sales Form -->
    <div class="box">
        <h3><%= (editId != null) ? "Edit Sale Record" : "Enter New Sale" %></h3>
        <form action="SalesServlet" method="post">
            <input type="hidden" name="id" value="<%= editId != null ? editId : "" %>">
            <select name="bookId" required>
                <option value="">-- Select Book --</option>
                <%
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_books", "root", "");
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM books");
                    ResultSet rs = ps.executeQuery();
                    while (rs.next()) {
                        String bookId = String.valueOf(rs.getInt("id"));
                %>
                    <option value="<%= bookId %>" <%= (bookId.equals(editBookId)) ? "selected" : "" %>>
                        <%= rs.getString("title") %> - Rs. <%= rs.getInt("price") %>
                    </option>
                <% } %>
            </select>
            <input type="number" name="quantity" placeholder="Quantity" value="<%= editQuantity %>" min="1" required>
            <button type="submit" name="action" value="<%= (editId != null) ? "update" : "add" %>">
                <%= (editId != null) ? "Update Sale" : "Add Sale" %>
            </button>
        </form>
    </div>

    <!-- View Transactions -->
    <div class="box">
        <h3>View All Sales Transactions</h3>
        <table>
            <tr>
                <th>ID</th><th>Book</th><th>Quantity</th><th>Total</th><th>Staff</th><th>Date</th><th>Action</th>
            </tr>
            <%
                PreparedStatement ps2 = con.prepareStatement(
                    "SELECT s.id, b.title, s.quantity, (b.price * s.quantity) AS total, s.staff, s.sale_date FROM sales s JOIN books b ON s.book_id = b.id"
                );
                ResultSet rs2 = ps2.executeQuery();
                while (rs2.next()) {
            %>
            <tr>
                <td><%= rs2.getInt("id") %></td>
                <td><%= rs2.getString("title") %></td>
                <td><%= rs2.getInt("quantity") %></td>
                <td>Rs. <%= rs2.getInt("total") %></td>
                <td><%= rs2.getString("staff") %></td>
                <td><%= rs2.getDate("sale_date") %></td>
                <td>
                    <a href="staff_dashboard.jsp?edit=<%= rs2.getInt("id") %>" class="edit">Edit</a>
                    <a href="SalesServlet?action=delete&id=<%= rs2.getInt("id") %>" class="del" onclick="return confirm('Are you sure?')">Delete</a>
                    
                </td>
            </tr>
            <% } %>
        </table>
        <p><a href="sales_report.jsp">📈 View Sales Report</a></p>

    </div>

</div>
</body>
</html>
