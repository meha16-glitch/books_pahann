<%-- 
    Document   : home
    Created on : 5 Aug 2025, 13:39:28
    Author     : Mathu
--%>

<%@ page import="java.sql.*, java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%-- ============= Session / Role Guard ============= --%>
<%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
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

<%-- Small HTML escape helper for safe value output --%>
<%! 
    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("&","&amp;")
                .replace("<","&lt;")
                .replace(">","&gt;")
                .replace("\"","&quot;")
                .replace("'","&#39;");
    }
%>

<%
    // Read query params for search and category
    String qParam   = request.getParameter("q");      // search text
    String catParam = request.getParameter("cat");    // category
    if (qParam == null)   qParam = "";
    if (catParam == null) catParam = "";

    // We'll load distinct categories to show in the filter <select>
    List<String> categories = new ArrayList<>();
    try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_books","root","")) {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (PreparedStatement pcat = con.prepareStatement("SELECT DISTINCT category FROM books ORDER BY category");
             ResultSet rc = pcat.executeQuery()) {
            while (rc.next()) {
                String c = rc.getString(1);
                if (c != null && !c.trim().isEmpty()) categories.add(c);
            }
        }
    } catch (Exception ignore) { /* optional: log */ }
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
            margin: 0;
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
        .navbar a:hover { background-color: #575757; }
        .nav-right {
            display: flex;
            gap: 10px;
            align-items: center;
            justify-content: center;
            flex-wrap: wrap;
            padding: 12px 10px 0 10px;
        }
        .welcome { color: #666; font-size: 14px; }

        .search-box { display: flex; gap: 8px; align-items: center; }
        .search-input {
            padding: 8px 10px;
            width: 260px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .search-select {
            padding: 8px 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            min-width: 160px;
            background: #fff;
        }
        .btn {
            background-color: green;
            color: white;
            padding: 8px 15px;
            border: none;
            cursor: pointer;
            border-radius: 5px;
        }
        .btn:hover { filter: brightness(0.95); }

        h2 { margin: 18px 0 6px 0; }

        .book-card {
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
            display: inline-block;
            margin: 20px;
            padding: 15px;
            width: 180px;
            vertical-align: top;
        }
        .book-card img {
            width: 150px;
            height: 200px;
            object-fit: cover;
            border-radius: 4px;
        }
        .book-card h4 { margin: 10px 0 6px 0; }
        .book-card p  { margin: 4px 0; color: #444; }
        .results-hint { color:#777; font-size: 13px; margin-top: 4px; }
        .empty { color:#999; margin: 24px 0 40px 0; }
    </style>
</head>
<body>
    <div class="navbar">
        <a href="home.jsp">🏠 Home</a>
        <a href="about.jsp">📖 About</a>
        <a href="cart.jsp">🛒 Cart</a>
        <a href="logout.jsp">🔓 Logout</a>
    </div>
    <div class="nav-right">
        <form class="search-box" action="home.jsp" method="get">
            <input class="search-input" type="text" name="q"
                   placeholder="Search by title or author…"
                   value="<%= esc(qParam) %>">
            <select class="search-select" name="cat">
                <option value="">All categories</option>
                <%
                    for (String c : categories) {
                        String sel = c.equals(catParam) ? "selected" : "";
                %>
                    <option value="<%= esc(c) %>" <%= sel %>><%= esc(c) %></option>
                <%
                    }
                %>
            </select>
            <button class="btn" type="submit">Search</button>
        </form>
        <span class="welcome">Welcome, <%= esc(String.valueOf(session.getAttribute("username"))) %></span>
    </div>

    <h2>Available Books</h2>
    <div class="results-hint">
        <%
            boolean showingFilter = (qParam != null && !qParam.trim().isEmpty()) ||
                                    (catParam != null && !catParam.trim().isEmpty());
            if (showingFilter) {
        %>
            Showing results for
            <%= (!qParam.trim().isEmpty() ? ("“" + esc(qParam) + "”") : "all") %>
            <%= (!catParam.trim().isEmpty() ? (" in “" + esc(catParam) + "”") : "") %>
        <%
            }
        %>
    </div>

    <%
        // ====== Results ======
        int shown = 0;
        try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_books","root","")) {
            Class.forName("com.mysql.cj.jdbc.Driver");

            PreparedStatement ps;
            if (!qParam.trim().isEmpty()) {
                ps = con.prepareStatement(
                    "SELECT * FROM books WHERE title LIKE ? OR author LIKE ? ORDER BY title"
                );
                ps.setString(1, "%" + qParam.trim() + "%");
                ps.setString(2, "%" + qParam.trim() + "%");
            } else if (!catParam.trim().isEmpty()) {
                ps = con.prepareStatement(
                    "SELECT * FROM books WHERE category = ? ORDER BY title"
                );
                ps.setString(1, catParam.trim());
            } else {
                ps = con.prepareStatement("SELECT * FROM books ORDER BY title");
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    shown++;
    %>
                    <div class="book-card">
                        <img src="images/<%= esc(rs.getString("image")) %>" alt="Book Image">
                        <h4><%= esc(rs.getString("title")) %></h4>
                        <p><%= esc(rs.getString("author")) %></p>
                        <p>Rs. <%= esc(rs.getString("price")) %></p>

                        <form action="CartServlet" method="post">
                            <input type="hidden" name="bookId" value="<%= rs.getInt("id") %>">
                            <input type="hidden" name="title"   value="<%= esc(rs.getString("title")) %>">
                            <input type="hidden" name="price"   value="<%= esc(rs.getString("price")) %>">
                            <button type="submit" class="btn">Add to Cart</button>
                        </form>
                    </div>
    <%
                }
            }
        } catch (Exception e) {
            out.println("<div class='empty'>Error: " + esc(e.getMessage()) + "</div>");
        }

        if (shown == 0) {
            out.println("<div class='empty'>No books found.</div>");
        }
    %>

</body>
</html>
