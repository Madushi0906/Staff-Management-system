package com.Model;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.Controllers.admin;



public class LoginDBUtil {

	private static boolean success;
	private static Connection con = null;
	private static Statement stat = null;
	private static ResultSet re = null;

	public static List<admin> validate(String uemail, String password){
		ArrayList<admin> us = new ArrayList<>();
		//
		try {
			
			con = com.Dbconnection.DBConnection.getConnection();
			stat = con.createStatement();
			String sql = "select * from admin where email='"+uemail+"' and password= '"+password+"'";
			ResultSet rs = stat.executeQuery(sql);
			if(rs.next()) {
				int ad_id = rs.getInt(1);
				String email = rs.getString(2);
				String upassword = rs.getString(3);
				
				admin u= new admin(ad_id,email,upassword);
				us.add(u);
			}
			
		
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return us;
	}


	


}
