package com.Controllers;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Model.DepartmentDBUtil;


/**
 * Servlet implementation class DepartmentUpdateServlet
 */
@WebServlet("/DepartmentUpdateServlet")
public class DepartmentUpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;


	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    int did = Integer.parseInt(request.getParameter("dptid"));
	    String name = request.getParameter("dptname");
	    String dptcode = request.getParameter("dptcode");
	    String dptdescription = request.getParameter("dptdescription");
	    String dpthead = request.getParameter("dpthead");

	    boolean isUpdated = DepartmentDBUtil.updatedepartment(did, name, dptcode, dptdescription, dpthead);

	    if (isUpdated) {


	    	response.sendRedirect("departmentall");

	    } else {
	        response.getWriter().println("Update failed.");
	    }
	}
}
