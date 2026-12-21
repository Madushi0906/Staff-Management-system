package com.Controllers;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Model.ProfileDBUtil;
import com.Model.TicketDBUtil;

/**
 * Servlet implementation class TicketInsertServlet
 */
@WebServlet("/TicketInsertServlet")
public class TicketInsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

		List<Profile> profiles = ProfileDBUtil.getAllProfiles();
		request.setAttribute("profilels", profiles);

	    int empid = Integer.parseInt(request.getParameter("empid"));
	    String ticketsubject = request.getParameter("ticketsubject");
	    String ticketdescription = request.getParameter("ticketdescription");
	    String empphone = request.getParameter("empphone");
	 
	    int dptid = Integer.parseInt(request.getParameter("dptid"));
	    boolean isTrue = TicketDBUtil.insertTicket(empid, ticketsubject, ticketdescription, empphone,dptid);

	    if (isTrue) {
	        // redirect to login page
	        response.sendRedirect("ticketview");
	    } else {
	    	 response.getWriter().println("profile Insert failed.");
	    }
	}

}
