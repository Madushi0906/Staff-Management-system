package com.Model;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.Controllers.Ticket;

public class TicketDBUtil {


		private static boolean success;
		private static Connection con = null;
		private static Statement stat = null;
		private static ResultSet re = null;
		  private static PreparedStatement ps = null;


		public static boolean insertTicket(int empid, String ticketsubject, String ticketdescription, String empphone,int dptid) {
		
		    boolean isSuccess = false;

		    try {
		        con = com.Dbconnection.DBConnection.getConnection();
		        stat = con.createStatement();
		        String sql = "INSERT INTO ticket (emp_id, ticket_subject, ticket_description, emp_phone,dpt_id) VALUES ('" + empid + "', '" + ticketsubject + "', '" + ticketdescription + "', '" + empphone + "','" + dptid + "')";
		        int rs = stat.executeUpdate(sql);

		        if (rs > 0) {
		            isSuccess = true;
		        }
		    } catch (Exception e) {
		        e.printStackTrace();
		    }

		    return isSuccess;
		}
		
		public static boolean updateTicket(int tiid, int empid, String ticketsubject, String ticketdescription, String empphone,int dptid) {
		    boolean success = false;
		  
		    try {
		        con = com.Dbconnection.DBConnection.getConnection();
		        stat = con.createStatement();
		        String sql = "UPDATE ticket SET emp_id='" + empid + "', ticket_subject='" + ticketsubject + "', ticket_description='" + ticketdescription + "', emp_phone='" + empphone + "', dpt_id='" + dptid + "' WHERE ticket_id=" + tiid;
		        int rs = stat.executeUpdate(sql);

		        if (rs > 0) {
		            success = true;
		        }
		    } catch (Exception e) {
		        e.printStackTrace();
		    }

		    return success;
		}
		
		public static boolean deleteTicket(int eid) {
		     try {
		            con = com.Dbconnection.DBConnection.getConnection();
		            String sql = "DELETE FROM ticket WHERE ticket_id=?";
		            ps = con.prepareStatement(sql);
		            ps.setInt(1, eid);

		            int result = ps.executeUpdate();
		            return result > 0;
		        } catch (Exception e) {
		            e.printStackTrace();
		        }
		        return false;
		    }
		
		public static List<Ticket> getTickets() {
		    ArrayList<Ticket> tickets = new ArrayList<>();
		    try {
		        con = com.Dbconnection.DBConnection.getConnection();

		        String sql = "SELECT t.ticket_id, t.emp_id, t.ticket_subject, t.ticket_description, t.emp_phone, " +
		                     "t.dpt_id, p.emp_name, d.dpt_name " +
		                     "FROM ticket t " +
		                     "JOIN profile p ON t.emp_id = p.emp_id " + 
		                     "JOIN department d ON t.dpt_id = d.dpt_id";

		        ps = con.prepareStatement(sql);
		        
		        re = ps.executeQuery();

		        while (re.next()) {
		            Ticket t = new Ticket(
		                    re.getInt("ticket_id"),
		                    re.getInt("emp_id"),
		                    re.getString("ticket_subject"),
		                    re.getString("ticket_description"),
		                    re.getString("emp_phone"),
		                    re.getInt("dpt_id"),
		                    re.getString("emp_name"), 
		                    re.getString("dpt_name")  
		            );
		            tickets.add(t);
		        }
		    } catch (Exception e) {
		        e.printStackTrace();
		    } finally {
		        try {
		            if (re != null) re.close();
		            if (ps != null) ps.close();
		            if (con != null) con.close();
		        } catch (Exception e) {
		            e.printStackTrace();
		        }
		    }
		    return tickets;
		}



	}

