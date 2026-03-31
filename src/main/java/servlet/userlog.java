package servlet;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.user;
import service.services;

/**
 * Servlet implementation class userlog
 */
@WebServlet("/userlog")
public class userlog extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public userlog() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Check if cookies are available and pre-fill username
        String savedUsername = null;
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie c : cookies) {
                if ("username".equals(c.getName())) {
                    savedUsername = c.getValue();
                    break;
                }
            }
        }

        if (savedUsername != null) {
            request.setAttribute("savedUsername", savedUsername);
        }

        request.getRequestDispatcher("userlog.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Create user object
        user app3 = new user();
        app3.setName(username);
        app3.setPassword(password);

        // Call service method
        services app4 = new services();
        boolean status = app4.login(app3);

        if (status) {
            // Login success → create session and cookie
            HttpSession session = request.getSession();
            session.setAttribute("username", username);

            // Create cookie (valid for 7 days)
            Cookie userCookie = new Cookie("username", username);
            userCookie.setMaxAge(7 * 24 * 60 * 60);
            response.addCookie(userCookie);

            response.sendRedirect("home.jsp");
        } else {
            
            request.setAttribute("errorMessage", "Invalid Username or Password!");
            request.getRequestDispatcher("userlog.jsp").forward(request, response);
        }
    }
}
