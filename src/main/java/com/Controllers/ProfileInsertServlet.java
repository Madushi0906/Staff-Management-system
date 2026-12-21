package com.Controllers;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.Model.ProfileDBUtil;

@WebServlet("/ProfileInsertServlet")
public class ProfileInsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    String name = request.getParameter("empname");
	    String email = request.getParameter("empemail");
	    String phone = request.getParameter("empphone");
	    String edis = request.getParameter("empdesignation");

	    boolean isTrue = ProfileDBUtil.insertUser(name, email, phone, edis);

	    if (isTrue) {

	        response.sendRedirect("staffview");
	    } else {
	    	 response.getWriter().println("profile Insert failed.");
	    }
	}
}


