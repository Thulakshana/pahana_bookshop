package servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.user;
import service.services;


/**
 * Servlet implementation class sign
 */
@WebServlet("/sign")
public class sign extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public sign() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		
		user cus1=new user();
		cus1.setUserid(Integer.parseInt(request.getParameter("userid")));
		cus1.setName(request.getParameter("name"));
		cus1.setAddress(request.getParameter("address"));
		cus1.setTel(Integer.parseInt(request.getParameter("tel")));
		cus1.setEmail(request.getParameter("email"));
		cus1.setPassword(request.getParameter("password"));
		
		
		services serve=new services();
		serve.adduser(cus1);
		
		RequestDispatcher app1=request.getRequestDispatcher("home.jsp");
		app1.forward(request, response);
	}

}
