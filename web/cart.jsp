<%-- 
    Document   : cart
    Created on : 5 Aug 2025, 19:59:55
    Author     : Mathu
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%
    List<Map<String, String>> cart = (List<Map<String, String>>) session.getAttribute("cart");
    double total = 0.0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>🛒 Your Cart</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f8f8;
            margin: 0;
            text-align: center;
        }
        table {
            margin: auto;
            width: 70%;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 15px;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #eee;
        }
        .total {
            font-weight: bold;
            background-color: #f0f0f0;
        }
        .btn {
            margin-top: 20px;
            padding: 12px 25px;
            background-color: #4CAF50;
            color: white;
            border: none;
            font-size: 16px;
            border-radius: 6px;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #3e8e41;
        }
        .empty {
            color: #888;
            font-size: 18px;
            font-style: italic;
        }
        .navbar {
            background-color: #333;
            overflow: hidden;
            padding: 10px 20px;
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
        <a href="home.jsp">🏠 Home</a>
        <a href="about.jsp">📖 About</a>
        <a href="cart.jsp">🛒 Cart</a>
        <a href="logout.jsp">🔓 Logout</a>      
    
</div>

    <h2>📚 Your Cart</h2>

    <% if (cart == null || cart.isEmpty()) { %>
        <p class="empty">Your cart is empty.</p>
    <% } else { %>
        <table>
            <tr>
                <th>Book Title</th>
                <th>Price (Rs.)</th>
            </tr>
            <% for (Map<String, String> item : cart) { 
                   String title = item.get("title");
                   double price = Double.parseDouble(item.get("price"));
                   total += price;
            %>
                <tr>
                    <td><%= title %></td>
                    <td><%= String.format("%.2f", price) %></td>
                </tr>
            <% } %>
            <tr class="total">
                <td>Total</td>
                <td><%= String.format("%.2f", total) %> Rs.</td>
            </tr>
        </table>

        <a href="checkout.jsp"><button class="btn">Proceed to Checkout</button></a>
    <% } %>

</body>
</html>
