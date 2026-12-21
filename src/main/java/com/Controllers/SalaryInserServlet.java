package com.Controllers;

import java.io.IOException;
import java.math.BigDecimal;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Model.SalaryDBUtil;
import com.Model.TicketDBUtil;

/**
 * Servlet implementation class SalaryInserServlet
 */
@WebServlet("/SalaryInserServlet")
public class SalaryInserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	   
	    int empid = Integer.parseInt(request.getParameter("empid"));
	    BigDecimal basicsalary = new BigDecimal(request.getParameter("basicsalary"));
	    BigDecimal ot = new BigDecimal(request.getParameter("ot"));
	    BigDecimal toatlsal = new BigDecimal(request.getParameter("toatlsal"));
	 
	 
	    boolean isTrue = SalaryDBUtil.inserSalary(empid, basicsalary, ot, toatlsal);

	    if (isTrue) {
	        // redirect to login page
	        response.sendRedirect("salaryview");
	    } else {
	    	 response.getWriter().println(" Insert failed.");
	    }
	}

}
