package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import service.services;
import service.services.LoginService;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    services outer = new services();
    services.LoginService loginService = outer.new LoginService();


    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get user inputs
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Validate credentials
        if (loginService.validateUser(username, password)) {
            // Redirect to home.jsp
            response.sendRedirect("admin_home.jsp");
        } else {
            // Invalid credentials, send back to login page with error
            request.setAttribute("errorMessage", "Invalid username or password!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
