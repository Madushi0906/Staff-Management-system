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


@WebServlet("/ViewProfileServlet")
public class ViewProfileServlet extends HttpServlet {
	 protected void doGet(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {

	        List<Profile> profiles = ProfileDBUtil.getProfiles();
	        request.setAttribute("profileList", profiles);

	        RequestDispatcher dispatcher = request.getRequestDispatcher("all_profiles.jsp");
	        dispatcher.forward(request, response);
	        
	        
	    }

}
