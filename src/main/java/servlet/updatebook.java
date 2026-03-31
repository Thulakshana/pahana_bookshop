package servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.book;
import service.services;

/**
 * Servlet implementation class updatebook
 */
@WebServlet("/updatebook")
public class updatebook extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public updatebook() {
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
		  book bk = new book();
	        bk.setBookid(Integer.parseInt(request.getParameter("bookid")));
	        bk.setTitle(request.getParameter("title"));
	        bk.setAuthor(request.getParameter("author"));
	        bk.setPublisher(request.getParameter("publisher"));
	        bk.setCategory(request.getParameter("category"));
	        bk.setEdition(request.getParameter("edition"));
	        bk.setLanguage(request.getParameter("language"));
	        bk.setDescription(request.getParameter("description"));
	        bk.setImage(request.getParameter("image"));
	        bk.setPrice(Integer.parseInt(request.getParameter("price")));

	        services serviceObj = new services();
	        serviceObj.updatebook(bk);

	        // Redirect or forward after update
	        RequestDispatcher rd = request.getRequestDispatcher("home.jsp");
	        rd.forward(request, response);
	    }
	}


