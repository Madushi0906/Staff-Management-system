package com.Controllers;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Model.SalaryDBUtil;


/**
 * Servlet implementation class ViewSalryServlet
 */
@WebServlet("/ViewSalryServlet")
public class ViewSalryServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    
	 protected void doGet(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {

	        List<Salary> salary = SalaryDBUtil.getSalary();
	        request.setAttribute("salaryList", salary);

	        RequestDispatcher dispatcher = request.getRequestDispatcher("all_salary.jsp");
	        dispatcher.forward(request, response);
	        
	        
	    }

}
