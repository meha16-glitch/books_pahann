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

public class BookDAO {

    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_books", "root", "");
    }

    public List<String[]> getAllBooks() throws Exception {
        List<String[]> list = new ArrayList<>();
        Connection con = getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT id, title FROM books");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            list.add(new String[]{rs.getString("id"), rs.getString("title")});
        }
        con.close();
        return list;
    }
}

