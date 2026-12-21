package com.Model;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.Controllers.Salary;


public class SalaryDBUtil {

	private static boolean success;
	private static Connection con = null;
	private static Statement stat = null;
	private static ResultSet re = null;
	private static PreparedStatement ps = null;


	public static boolean inserSalary(int empid, BigDecimal basicsalary, BigDecimal ot, BigDecimal toatlsal) {

	    boolean isSuccess = false;

	    try {
	        con = com.Dbconnection.DBConnection.getConnection();
	        stat = con.createStatement();
	        String sql = "INSERT INTO salary (emp_id, basic_salary, ot, toatl_sal) VALUES ('" + empid + "', '" + basicsalary + "', '" + ot + "', '" + toatlsal + "')";
	        int rs = stat.executeUpdate(sql);

	        if (rs > 0) {
	            isSuccess = true;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return isSuccess;
	}
	
	public static boolean updateSalary(int salid, int empid, BigDecimal basicsalary, BigDecimal ot, BigDecimal toatlsal) {
	    boolean success = false;
	 
	    try {
	        con = com.Dbconnection.DBConnection.getConnection();
	        stat = con.createStatement();
	        String sql = "UPDATE salary SET emp_id='" + empid + "', basic_salary='" + basicsalary + "', ot='" + ot + "', toatl_sal='" + toatlsal + "' WHERE sal_id=" + salid;
	        int rs = stat.executeUpdate(sql);

	        if (rs > 0) {
	            success = true;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return success;
	}
	
	public static boolean deletesalary(int sid) {
	     try {
	            con = com.Dbconnection.DBConnection.getConnection();
	            String sql = "DELETE FROM salary WHERE sal_id=?";
	            ps = con.prepareStatement(sql);
	            ps.setInt(1, sid);

	            int result = ps.executeUpdate();
	            return result > 0;
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return false;
	    }
	
	public static List<Salary> getSalary() {
	    ArrayList<Salary> salaryList = new ArrayList<>();
	    try {
	        con = com.Dbconnection.DBConnection.getConnection();

	        String sql = "SELECT s.sal_id, s.emp_id, s.basic_salary, s.ot, s.toatl_sal, p.emp_name " +
	                     "FROM salary s " +
	                     "INNER JOIN profile p ON s.emp_id = p.emp_id";
	        ps = con.prepareStatement(sql);
	     
	        re = ps.executeQuery();

	        while (re.next()) {
	            Salary salary = new Salary(
	                    re.getInt("sal_id"),
	                    re.getInt("emp_id"),
	                    re.getBigDecimal("basic_salary"),
	                    re.getBigDecimal("ot"),
	                    re.getBigDecimal("toatl_sal")
	            );
	            
	            salary.setEmpName(re.getString("emp_name")); 
	            salaryList.add(salary);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return salaryList;
	}


}