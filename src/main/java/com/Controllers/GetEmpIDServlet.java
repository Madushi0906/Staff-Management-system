package com.Controllers;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Model.ProfileDBUtil;

/**
 * Servlet implementation class GetEmpIDServlet
 */
@WebServlet("/GetEmpIDServlet")
public class GetEmpIDServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;


	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {
		
		List<Profile> profiles = ProfileDBUtil.getAllProfiles();
		request.setAttribute("profilelList", profiles);
		
		RequestDispatcher dispatcher = request.getRequestDispatcher("add_salary.jsp");
		dispatcher.forward(request, response);

	}

}
