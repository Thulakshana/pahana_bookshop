package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import service.services;

@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public DeleteUserServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Get userid from query string
        String useridStr = request.getParameter("userid");
        if (useridStr != null && !useridStr.isEmpty()) {
            try {
                int userid = Integer.parseInt(useridStr);
                services serve = new services();
                serve.deleteUser(userid);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        // Redirect back to JSP after deletion
        response.sendRedirect("userList.jsp");
    }
}
