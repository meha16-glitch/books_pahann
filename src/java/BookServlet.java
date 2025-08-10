/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/BookServlet")
public class BookServlet extends HttpServlet {

    // POST method - for adding books
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String priceStr = request.getParameter("price");
        String category = request.getParameter("category");
        String image = request.getParameter("image");

        try {
            int price = Integer.parseInt(priceStr);

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_books", "root", "");

            String sql = "INSERT INTO books (title, author, price, category, image) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, title);
            ps.setString(2, author);
            ps.setInt(3, price);
            ps.setString(4, category);
            ps.setString(5, image);

            int row = ps.executeUpdate();
            con.close();

            if (row > 0) {
                response.sendRedirect("admin_dashboard.jsp?msg=Book added successfully");
            } else {
                response.sendRedirect("admin_dashboard.jsp?msg=Failed to add book");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp?msg=Error: " + e.getMessage());
        }
    }

    // ✅ GET method - for DELETE
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            String id = request.getParameter("id");

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_books", "root", "");
                PreparedStatement ps = con.prepareStatement("DELETE FROM books WHERE id = ?");
                ps.setInt(1, Integer.parseInt(id));
                ps.executeUpdate();
                con.close();

                response.sendRedirect("admin_dashboard.jsp?msg=Book deleted successfully");
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("admin_dashboard.jsp?msg=Error deleting book: " + e.getMessage());
            }
        }
    }
}
