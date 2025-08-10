/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/SalesServlet")
public class SalesServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String bookId = request.getParameter("bookId");
        String quantityStr = request.getParameter("quantity");
        String staff = (String) request.getSession().getAttribute("username");

        try {
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_books", "root", "");
            PreparedStatement ps;

            if (action.equals("add")) {
                int quantity = Integer.parseInt(quantityStr);
                ps = con.prepareStatement("INSERT INTO sales (book_id, quantity, staff, sale_date) VALUES (?, ?, ?, NOW())");
                ps.setInt(1, Integer.parseInt(bookId));
                ps.setInt(2, quantity);
                ps.setString(3, staff);
                ps.executeUpdate();
                response.sendRedirect("staff_dashboard.jsp?msg=Sale+Added+Successfully");
            } else if (action.equals("update")) {
                String id = request.getParameter("id");
                int quantity = Integer.parseInt(quantityStr);
                ps = con.prepareStatement("UPDATE sales SET book_id=?, quantity=?, staff=? WHERE id=?");
                ps.setInt(1, Integer.parseInt(bookId));
                ps.setInt(2, quantity);
                ps.setString(3, staff);
                ps.setInt(4, Integer.parseInt(id));
                ps.executeUpdate();
                response.sendRedirect("staff_dashboard.jsp?msg=Sale+Updated+Successfully");
            }

        } catch (Exception e) {
            response.sendRedirect("staff_dashboard.jsp?msg=Error:+Something+went+wrong");
            e.printStackTrace();
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String id = request.getParameter("id");
        if ("delete".equals(action)) {
            try {
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_books", "root", "");
                PreparedStatement ps = con.prepareStatement("DELETE FROM sales WHERE id=?");
                ps.setInt(1, Integer.parseInt(id));
                ps.executeUpdate();
                response.sendRedirect("staff_dashboard.jsp?msg=Sale+Deleted+Successfully");
            } catch (Exception e) {
                response.sendRedirect("staff_dashboard.jsp?msg=Error:+Could+not+delete");
                e.printStackTrace();
            }
        }
    }
}
