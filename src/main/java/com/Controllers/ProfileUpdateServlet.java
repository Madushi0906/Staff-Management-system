package com.Controllers;

import java.io.IOException;
import java.util.List;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.Model.ProfileDBUtil;

@WebServlet("/ProfileUpdateServlet")
public class ProfileUpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;



		protected void doPost(HttpServletRequest request, HttpServletResponse response)
		        throws ServletException, IOException {

		    int eid = Integer.parseInt(request.getParameter("empid"));
		    String name = request.getParameter("empname");
		    String email = request.getParameter("empemail");
		    String phone = request.getParameter("empphone");
		    String empdesignation = request.getParameter("empdesignation");

		    boolean isUpdated = ProfileDBUtil.updateProfile(eid, name, email, phone, empdesignation);

		    if (isUpdated) {
	

		    	response.sendRedirect("staffview");

		    } else {
		        response.getWriter().println("Update failed.");
		    }
		}
	}





