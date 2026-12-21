package com.Controllers;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


import com.Model.SalaryDBUtil;

/**
 * Servlet implementation class DeleteSalaryServlet
 */
@WebServlet("/DeleteSalaryServlet")
public class DeleteSalaryServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int sid = Integer.parseInt(request.getParameter("salid"));

        // Try to delete the user
        boolean isDeleted = SalaryDBUtil.deletesalary(sid);

        if (isDeleted) {
  
            response.sendRedirect("salaryview");
        } else {
            // If deletion fails due to related records, show an error message
        	response.getWriter().println("Deletion failed.");
        }
    }

}
