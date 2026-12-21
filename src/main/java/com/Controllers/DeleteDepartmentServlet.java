package com.Controllers;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Model.DepartmentDBUtil;



/**
 * Servlet implementation class DeleteDepartmentServlet
 */
@WebServlet("/DeleteDepartmentServlet")
public class DeleteDepartmentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int did = Integer.parseInt(request.getParameter("dptid"));

        // Try to delete the user
        boolean isDeleted = DepartmentDBUtil.deletedepartment(did);

        if (isDeleted) {
  
            response.sendRedirect("departmentall");
        } else {
            // If deletion fails due to related records, show an error message
        	response.getWriter().println("Deletion failed.");
        }
    }
}
