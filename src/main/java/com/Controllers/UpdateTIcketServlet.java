package com.Controllers;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Model.ProfileDBUtil;
import com.Model.TicketDBUtil;

/**
 * Servlet implementation class UpdateTIcketServlet
 */
@WebServlet("/UpdateTIcketServlet")
public class UpdateTIcketServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;



	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {
		   int tiid = Integer.parseInt(request.getParameter("ticketid"));
		   int empid = Integer.parseInt(request.getParameter("empid"));
		    String ticketsubject = request.getParameter("ticketsubject");
		    String ticketdescription = request.getParameter("ticketdescription");
		    String empphone = request.getParameter("empphone");
		 
		    int dptid = Integer.parseInt(request.getParameter("dptid"));

	    boolean isUpdated = TicketDBUtil.updateTicket(tiid,empid, ticketsubject, ticketdescription, empphone,dptid);

	    if (isUpdated) {


	    	response.sendRedirect("ticketview");

	    } else {
	        response.getWriter().println("Update failed.");
	    }
	}
}

