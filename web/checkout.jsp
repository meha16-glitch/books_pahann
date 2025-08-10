<%-- 
    Document   : checkout
    Created on : 5 Aug 2025, 19:02:14
    Author     : Mathu
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f0f0f0;
            padding: 40px;
        }
        .container {
            background: white;
            padding: 25px;
            width: 50%;
            margin: auto;
            border-radius: 8px;
            box-shadow: 0 0 10px gray;
        }
        input, select, textarea, button {
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        button {
            background: green;
            color: white;
            border: none;
            cursor: pointer;
        }
        button:hover {
            background: darkgreen;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>📦 Checkout</h2>
        <form action="ConfirmPurchaseServlet" method="post">
            <label for="name">Full Name</label>
            <input type="text" name="name" required>

            <label for="email">Email</label>
            <input type="email" name="email" required>

            <label for="address">Delivery Address</label>
            <textarea name="address" rows="3" required></textarea>

            <label for="method">Payment Method</label>
            <select name="method" required>
                <option value="Cash on Delivery">Cash on Delivery</option>
                <option value="Card">Credit / Debit Card</option>
                <option value="Bank Transfer">Bank Transfer</option>
            </select>


            <button type="submit">Confirm & Place Order</button>
        </form>
    </div>
</body>
</html>
