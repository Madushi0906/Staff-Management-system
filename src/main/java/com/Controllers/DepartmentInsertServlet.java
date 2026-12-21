package com.Controllers;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Model.DepartmentDBUtil;


/**
 * Servlet implementation class DepartmentInsertServlet
 */
@WebServlet("/DepartmentInsertServlet")
public class DepartmentInsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    String name = request.getParameter("dptname");
	    String code = request.getParameter("dptcode");
	    String description = request.getParameter("dptdescription");
	    String head = request.getParameter("dpthead");

	    boolean isTrue = DepartmentDBUtil.insertDepartment(name, code, description, head);

	    if (isTrue) {
	        // redirect to login page
	        response.sendRedirect("departmentall");
	    } else {
	    	 response.getWriter().println("Insert failed.");
	    }
	}
}

