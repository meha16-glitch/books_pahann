/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ConfirmPurchaseServlet")
public class ConfirmPurchaseServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Step 1: Read form inputs
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        String method = request.getParameter("method");

        // Step 2: Prepare message content
        String subject = "Pahana Edu Bookstore - Order Confirmation";
        String message = "Dear " + name + ",\n\nThank you for ordering books from our store.\n"
                + "Your order will be delivered soon to:\n" + address + "\n\nRegards,\nPahana Edu Bookstore";

        // Step 3: Send the email
        EmailUtil.sendEmail(email, subject, message);

        // Step 4: Clear cart from session
        HttpSession session = request.getSession();
        session.removeAttribute("cart");

        // Step 5: Show confirmation message in browser
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html><body style='font-family:Arial; text-align:center;'>");
        out.println("<h2>✅ Thank you, " + name + "!</h2>");
        out.println("<p>Your order has been placed successfully.</p>");
        out.println("<p>Payment Method: <strong>" + method + "</strong></p>");
        out.println("<p>📦 Delivery Address: <em>" + address + "</em></p>");
        out.println("<p>📧 Confirmation Email sent to: <strong>" + email + "</strong></p>");
        out.println("<a href='home.jsp'>Back to Home</a>");
        out.println("</body></html>");
    }
}
