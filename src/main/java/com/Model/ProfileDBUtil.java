package com.Model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.Controllers.Profile;

public class ProfileDBUtil {
	private static boolean success;
	private static Connection con = null;
	private static Statement stat = null;
	private static ResultSet re = null;
	  private static PreparedStatement ps = null;


	public static boolean insertUser(String empname, String empemail, String empphone, String empdesignation) {
	    boolean isSuccess = false;

	    try {
	        con = com.Dbconnection.DBConnection.getConnection();
	        stat = con.createStatement();
	        String sql = "INSERT INTO profile (emp_name, emp_email, emp_phone, emp_designation) VALUES ('" + empname + "', '" + empemail + "', '" + empphone + "', '" + empdesignation + "')";
	        int rs = stat.executeUpdate(sql);

	        if (rs > 0) {
	            isSuccess = true;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return isSuccess;
	}
	
	public static boolean updateProfile(int eid, String name, String email, String phone, String empdesignation) {
	    boolean success = false;
	
	    try {
	        con = com.Dbconnection.DBConnection.getConnection();
	        stat = con.createStatement();
	        String sql = "UPDATE profile SET emp_name='" + name + "', emp_email='" + email + "', emp_phone='" + phone + "', emp_designation='" + empdesignation + "' WHERE emp_id=" + eid;
	        int rs = stat.executeUpdate(sql);

	        if (rs > 0) {
	            success = true;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return success;
	}
	
	public static boolean deleteProfile(int eid) {
	    Connection con = null;
	    PreparedStatement ps = null;
	    try {
	        con = com.Dbconnection.DBConnection.getConnection();
	        con.setAutoCommit(false);  

	        ps = con.prepareStatement("DELETE FROM salary WHERE emp_id = ?");
	        ps.setInt(1, eid);
	        ps.executeUpdate();

	        ps = con.prepareStatement("DELETE FROM ticket WHERE emp_id = ?");
	        ps.setInt(1, eid);
	        ps.executeUpdate();

	        ps = con.prepareStatement("DELETE FROM profile WHERE emp_id = ?");
	        ps.setInt(1, eid);
	        int result = ps.executeUpdate();

	        con.commit();  
	        return result > 0;
	    } catch (Exception e) {
	        e.printStackTrace();
	        try { if (con != null) con.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
	    } finally {
	        try { if (ps != null) ps.close(); if (con != null) con.close(); } catch (Exception e) { e.printStackTrace(); }
	    }
	    return false;
	}

	
    public static List<Profile> getProfiles() {
        ArrayList<Profile> profiles = new ArrayList<>();
        try {
            con = com.Dbconnection.DBConnection.getConnection();
            String sql = "SELECT * FROM profile";
            ps = con.prepareStatement(sql);
         
            re = ps.executeQuery();

            while (re.next()) {
            	Profile t = new Profile(
            			re.getInt("emp_id"),
            			re.getString("emp_name"),
            			re.getString("emp_email"),
            			re.getString("emp_phone"),
            			re.getString("emp_designation")
         
                );
            	profiles.add(t);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return profiles;
    }
    public static List<Profile> getAllProfiles() {
        List<Profile> profiles = new ArrayList<>();

        try {
            Connection con = com.Dbconnection.DBConnection.getConnection(); 
            String query = "SELECT emp_id, emp_name FROM profile"; 
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Profile profile = new Profile();
                profile.setEmpid(rs.getInt("emp_id"));
                profile.setEmpname(rs.getString("emp_name"));

                profiles.add(profile);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return profiles;
    }


}