/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

/**
 *
 * @author Mathu
 */


import java.sql.*;
import java.util.*;

public class SaleDAO {

    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_books", "root", "");
    }

    public List<String[]> getAllSales() throws Exception {
        List<String[]> list = new ArrayList<>();
        Connection con = getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT s.id, b.title, s.quantity, (s.quantity * b.price) AS total, s.staff, s.sale_date, s.book_id " +
            "FROM sales s JOIN books b ON s.book_id = b.id ORDER BY s.sale_date DESC"
        );
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            String[] row = new String[7];
            row[0] = rs.getString("id");
            row[1] = rs.getString("title");
            row[2] = rs.getString("quantity");
            row[3] = rs.getString("total");
            row[4] = rs.getString("staff");
            row[5] = rs.getString("sale_date");
            row[6] = rs.getString("book_id");
            list.add(row);
        }
        con.close();
        return list;
    }

    public List<String[]> getSalesByBook() throws Exception {
        List<String[]> list = new ArrayList<>();
        Connection con = getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT b.title AS book_name, SUM(s.quantity) AS total_qty FROM sales s " +
            "JOIN books b ON s.book_id = b.id GROUP BY s.book_id"
        );
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            list.add(new String[]{rs.getString("book_name"), rs.getString("total_qty")});
        }
        con.close();
        return list;
    }

    public double getTotalSale() throws Exception {
        double total = 0;
        Connection con = getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT SUM(b.price * s.quantity) AS total FROM sales s JOIN books b ON s.book_id = b.id");
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            total = rs.getDouble("total");
        }
        con.close();
        return total;
    }

    public List<String[]> getSalesByDate() throws Exception {
        List<String[]> list = new ArrayList<>();
        Connection con = getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT sale_date, SUM(b.price * s.quantity) AS daily_total FROM sales s JOIN books b ON s.book_id = b.id GROUP BY sale_date"
        );
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            list.add(new String[]{rs.getString("sale_date"), rs.getString("daily_total")});
        }
        con.close();
        return list;
    }
}
