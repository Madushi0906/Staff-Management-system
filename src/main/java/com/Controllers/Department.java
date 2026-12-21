package com.Controllers;

public class Department {
	private int dptid;
	private String dptname;
	private String dptcode;
	private String dptdescription;
	private String dpthead;
	public Department() {
		
	}
	public Department(int dptid, String dptname, String dptcode, String dptdescription, String dpthead) {

		this.dptid = dptid;
		this.dptname = dptname;
		this.dptcode = dptcode;
		this.dptdescription = dptdescription;
		this.dpthead = dpthead;
	}
	public int getDptid() {
		return dptid;
	}
	public void setDptid(int dptid) {
		this.dptid = dptid;
	}
	public String getDptname() {
		return dptname;
	}
	public void setDptname(String dptname) {
		this.dptname = dptname;
	}
	public String getDptcode() {
		return dptcode;
	}
	public void setDptcode(String dptcode) {
		this.dptcode = dptcode;
	}
	public String getDptdescription() {
		return dptdescription;
	}
	public void setDptdescription(String dptdescription) {
		this.dptdescription = dptdescription;
	}
	public String getDpthead() {
		return dpthead;
	}
	public void setDpthead(String dpthead) {
		this.dpthead = dpthead;
	}
	
}
