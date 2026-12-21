package com.Controllers;

public class Profile {
	private int empid;
	private String empname;
	private String empemail;
	private String empphone;
	private String empdesignation;
	 public Profile() {
	    }
	public Profile(int empid, String empname, String empemail, String empphone, String empdesignation) {
		this.empid = empid;
		this.empname = empname;
		this.empemail = empemail;
		this.empphone = empphone;
		this.empdesignation = empdesignation;
	}
	public int getEmpid() {
		return empid;
	}
	public void setEmpid(int empid) {
		this.empid = empid;
	}
	public String getEmpname() {
		return empname;
	}
	public void setEmpname(String empname) {
		this.empname = empname;
	}
	public String getEmpemail() {
		return empemail;
	}
	public void setEmpemail(String empemail) {
		this.empemail = empemail;
	}
	public String getEmpphone() {
		return empphone;
	}
	public void setEmpphone(String empphone) {
		this.empphone = empphone;
	}
	public String getEmpdesignation() {
		return empdesignation;
	}
	public void setEmpdesignation(String empdesignation) {
		this.empdesignation = empdesignation;
	}
	
	
}
