/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.util.*;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        
        HttpSession session = request.getSession();

        // Existing cart or new one
        List<Map<String, String>> cart = (List<Map<String, String>>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }

        // Get data from form
        String bookId = request.getParameter("bookId");
        String title = request.getParameter("title");
        String price = request.getParameter("price");

        // Create book map
        Map<String, String> book = new HashMap<>();
        book.put("bookId", bookId);
        book.put("title", title);
        book.put("price", price);

      
        cart.add(book);

     
        session.setAttribute("cart", cart);

      
        response.sendRedirect("cart.jsp");
    }
}
