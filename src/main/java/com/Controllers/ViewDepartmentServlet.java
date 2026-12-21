package com.Controllers;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Model.DepartmentDBUtil;



/**
 * Servlet implementation class ViewDepartmentServlet
 */
@WebServlet("/ViewDepartmentServlet")
public class ViewDepartmentServlet extends HttpServlet {
	 protected void doGet(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {

	        List<Department> departments = DepartmentDBUtil.getDepartments();
	        request.setAttribute("departmentList", departments);

	        RequestDispatcher dispatcher = request.getRequestDispatcher("all_department.jsp");
	        dispatcher.forward(request, response);
	        
	        
	    }


}
