package com.Model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.Controllers.Department;
import com.Controllers.Profile;


public class DepartmentDBUtil {
	private static boolean success;
	private static Connection con = null;
	private static Statement stat = null;
	private static ResultSet re = null;
	  private static PreparedStatement ps = null;


	public static boolean insertDepartment(String dptname, String code, String des, String head) {
	    boolean isSuccess = false;

	    try {
	        con = com.Dbconnection.DBConnection.getConnection();
	        stat = con.createStatement();
	        String sql = "INSERT INTO department (dpt_name, dpt_code, dpt_description, dpt_head) VALUES ('" + dptname + "', '" + code + "', '" + des + "', '" + head + "')";
	        int rs = stat.executeUpdate(sql);

	        if (rs > 0) {
	            isSuccess = true;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return isSuccess;
	}
	
	public static boolean updatedepartment(int did, String name, String dptcode, String dptdescription, String dpthead) {
	    boolean success = false;

	    try {
	        con = com.Dbconnection.DBConnection.getConnection();
	        stat = con.createStatement();
	        String sql = "UPDATE department SET dpt_name='" + name + "', dpt_code='" + dptcode + "', dpt_description='" + dptdescription + "', dpt_head='" + dpthead + "' WHERE dpt_id=" + did;
	        int rs = stat.executeUpdate(sql);

	        if (rs > 0) {
	            success = true;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return success;
	}
	
	
	public static boolean deletedepartment(int dptId) {
	    Connection con = null;
	    PreparedStatement ps = null;
	    try {
	        con = com.Dbconnection.DBConnection.getConnection();
	        con.setAutoCommit(false);  // Start transaction

	        // First delete tickets assigned to the department
	        ps = con.prepareStatement("DELETE FROM ticket WHERE dpt_id = ?");
	        ps.setInt(1, dptId);
	        ps.executeUpdate();

	        // Then delete the department itself
	        ps = con.prepareStatement("DELETE FROM department WHERE dpt_id = ?");
	        ps.setInt(1, dptId);
	        int result = ps.executeUpdate();

	        con.commit();  // Commit transaction
	        return result > 0;
	    } catch (Exception e) {
	        e.printStackTrace();
	        try { if (con != null) con.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
	    } finally {
	        try { if (ps != null) ps.close(); if (con != null) con.close(); } catch (Exception e) { e.printStackTrace(); }
	    }
	    return false;
	}

	
	
    public static List<Department> getDepartments() {
        ArrayList<Department> departments = new ArrayList<>();
        try {
            con = com.Dbconnection.DBConnection.getConnection();
            String sql = "SELECT * FROM department";
            ps = con.prepareStatement(sql);
         
            re = ps.executeQuery();

            while (re.next()) {
            	Department t = new Department(
            			re.getInt("dpt_id"),
            			re.getString("dpt_name"),
            			re.getString("dpt_code"),
            			re.getString("dpt_description"),
            			re.getString("dpt_head")
         
                );
            	departments.add(t);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return departments;
    }
    public static List<Department> getAllDepartments() {
        List<Department> departments = new ArrayList<>();

        try {
            Connection con = com.Dbconnection.DBConnection.getConnection(); 
            String query = "SELECT dpt_id, dpt_name FROM department"; 
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
            	Department department = new Department();
            	department.setDptid(rs.getInt("dpt_id"));
            	department.setDptname(rs.getString("dpt_name"));

                departments.add(department);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return departments;
    }

}