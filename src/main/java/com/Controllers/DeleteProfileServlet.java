package com.Controllers;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.Model.ProfileDBUtil;

@WebServlet("/DeleteProfileServlet")
public class DeleteProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int eid = Integer.parseInt(request.getParameter("empId"));

        // Try to delete the user
        boolean isDeleted = ProfileDBUtil.deleteProfile(eid);

        if (isDeleted) {
  
            response.sendRedirect("staffview");
        } else {
            // If deletion fails due to related records, show an error message
        	response.getWriter().println("Deletion failed.");
        }
    }
}

