package servlet;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import service.services; // import the outer class

@WebServlet("/sendbill")
public class SendBillServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        try {
            int bookid = Integer.parseInt(request.getParameter("bookid"));
            String title = request.getParameter("title");
            int count = Integer.parseInt(request.getParameter("count"));
            int total = Integer.parseInt(request.getParameter("total"));
            String email = request.getParameter("email");

            // ✅ Instantiate the inner BillingService class correctly
            services.BillingService billingService = new services().new BillingService();

            String filePath = billingService.generateBillAndSave(bookid, title, count, total);

            boolean sent = false;
            if (filePath != null) {
                String subject = "Your Book Bill - Pahana Book Shop";
                String message = "Dear Customer,\n\nPlease find attached your bill for the book purchase.\n\nThank you!";
                sent = billingService.sendBillByEmail(email, subject, message, filePath);
            }

            request.setAttribute("sent", sent);
            RequestDispatcher rd = request.getRequestDispatcher("billstatus.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("sent", false);
            RequestDispatcher rd = request.getRequestDispatcher("billstatus.jsp");
            rd.forward(request, response);
        }
    }
}
