<%-- 
    Document   : sales_report
    Created on : 7 Aug 2025, 10:05:38
    Author     : Mathu
--%>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    // Database connection
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_books", "root", "");

    // Get book names and quantity sold
    String query = "SELECT b.title, SUM(s.quantity) as total_qty FROM sales s JOIN books b ON s.book_id = b.id GROUP BY s.book_id";
    PreparedStatement ps = con.prepareStatement(query);
    ResultSet rs = ps.executeQuery();

    StringBuilder labels = new StringBuilder();
    StringBuilder data = new StringBuilder();
    String[] colors = {
        "'#e6194b'", "'#3cb44b'", "'#ffe119'", "'#4363d8'", "'#f58231'",
        "'#911eb4'", "'#46f0f0'", "'#f032e6'", "'#bcf60c'", "'#fabebe'"
    };
    int colorIndex = 0;
    StringBuilder bgColors = new StringBuilder();

    while (rs.next()) {
        labels.append("'").append(rs.getString("title")).append("',");
        data.append(rs.getInt("total_qty")).append(",");
        bgColors.append(colors[colorIndex % colors.length]).append(",");
        colorIndex++;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>📊 Book Sales Chart</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        body { font-family: Arial; text-align: center; background-color: #f9f9f9; }
        canvas { max-width: 900px; margin: auto; }
        .btn {
            margin-top: 20px;
            display: inline-block;
            padding: 10px 20px;
            background: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
         
    </style>
</head>
<body>
   


    <h2>📚 Book-wise Sales Quantity</h2>
    <canvas id="salesChart" width="800" height="400"></canvas>

    <a class="btn" href="staff_dashboard.jsp">⬅ Back to Dashboard</a>
<button onclick="window.print()">🖨️ Export to PDF</button>
    <button onclick="exportToExcel()">📤 Export to Excel</button>
    <script>
        const ctx = document.getElementById('salesChart').getContext('2d');
        const chart = new Chart(ctx, {
            type: 'bar',
            data: {
                labels: [<%= labels.toString() %>],
                datasets: [{
                    label: 'Quantity Sold',
                    data: [<%= data.toString() %>],
                    backgroundColor: [<%= bgColors.toString() %>],
                    borderWidth: 1
                }]
            },
            options: {
                responsive: true,
                scales: {
                    y: {
                        beginAtZero: true,
                        title: { display: true, text: 'Quantity Sold' }
                    },
                    x: {
                        title: { display: true, text: 'Book Name' }
                    }
                }
            }
        });
    </script>

</body>
</html>
