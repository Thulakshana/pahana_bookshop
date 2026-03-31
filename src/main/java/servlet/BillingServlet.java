package servlet;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import controller.database;
import service.services;
import service.services.BillingService;

@WebServlet("/BillingServlet")
public class BillingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int bookid = Integer.parseInt(request.getParameter("bookid"));
        int count = Integer.parseInt(request.getParameter("count"));

        services outer = new services();
        services.BillingService service = outer.new BillingService();
        int price = 0;
        String title = "";

        // Get price & title from DB
        try (Connection con = database.getconnection();
             PreparedStatement ps = con.prepareStatement("SELECT title, price FROM book WHERE bookid=?")) {

            ps.setInt(1, bookid);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                title = rs.getString("title");
                price = rs.getInt("price");
            } else {
                response.sendRedirect("billing.jsp?status=invalid");
                return;
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("billing.jsp?status=error");
            return;
        }

        int total = price * count;

        // Generate bill file & save to DB
        String filePath = service.generateBillAndSave(bookid, title, count, total);

        if (filePath == null) {
            response.sendRedirect("billing.jsp?status=error");
            return;
        }

        // Send bill file for download
        File file = new File(filePath);
        if (!file.exists()) {
            response.sendRedirect("billing.jsp?status=error");
            return;
        }

        response.setContentType("text/plain");
        response.setHeader("Content-Disposition", "attachment;filename=" + file.getName());

        try (FileInputStream fis = new FileInputStream(file)) {
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                response.getOutputStream().write(buffer, 0, bytesRead);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("billing.jsp?status=error");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }
}
