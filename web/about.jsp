<%-- 
    Document   : about
    Created on : 5 Aug 2025, 20:46:07
    Author     : Mathu
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>About Us - Pahana Edu Bookstore</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
        }

        .navbar {
            background-color: #333;
            overflow: hidden;
            padding: 10px 20px;
        }

        .navbar a {
            color: white;
            padding: 10px 15px;
            text-decoration: none;
            float: left;
        }

        .navbar a:hover {
            background-color: #575757;
        }

        .about-container {
            display: flex;
            align-items: center;
            justify-content: center;
            max-width: 1000px;
            margin: 50px auto;
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            padding: 30px;
        }

        .about-container img {
            width: 600px;
            height: auto;
            border-radius: 10px;
            margin-right: 30px;
        }

        .about-text {
            max-width: 600px;
        }

        .about-text h2 {
            color: #333;
        }

        .about-text p {
            line-height: 1.6;
            font-size: 16px;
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

    <div class="about-container">
        <img src="images/blog_1.jpg" alt="Bookstore Image">
        <div class="about-text">
            <h2>📚 About Pahana Edu Bookstore</h2>
            <p>Pahana Edu is a leading bookshop located in the heart of Colombo City. We aim to provide easy access to books in all categories, from fiction and non-fiction to science and kids’ books. With an easy-to-use online system, you can browse, add to cart, and order books from the comfort of your home.</p>
            <p>Our mission is to cultivate a love for reading and make knowledge accessible to everyone. Thank you for being part of our journey! 💚</p>
        </div>
    </div>

</body>
</html>
