package com.Controllers;

public class Ticket {
    private int ticketid;
    private int empid;
    private String ticketsubject;
    private String ticketdescription;
    private String empphone;
    private int dptid;
    private String empname;  // New field for employee name
    private String dptname;  // New field for department name

    public Ticket(int ticketid, int empid, String ticketsubject, String ticketdescription, String empphone, int dptid, String empname, String dptname) {
        this.ticketid = ticketid;
        this.empid = empid;
        this.ticketsubject = ticketsubject;
        this.ticketdescription = ticketdescription;
        this.empphone = empphone;
        this.dptid = dptid;
        this.empname = empname;   // Set employee name
        this.dptname = dptname;   // Set department name
    }

    public int getTicketid() {
        return ticketid;
    }

    public void setTicketid(int ticketid) {
        this.ticketid = ticketid;
    }

    public int getEmpid() {
        return empid;
    }

    public void setEmpid(int empid) {
        this.empid = empid;
    }

    public String getTicketsubject() {
        return ticketsubject;
    }

    public void setTicketsubject(String ticketsubject) {
        this.ticketsubject = ticketsubject;
    }

    public String getTicketdescription() {
        return ticketdescription;
    }

    public void setTicketdescription(String ticketdescription) {
        this.ticketdescription = ticketdescription;
    }

    public String getEmpphone() {
        return empphone;
    }

    public void setEmpphone(String empphone) {
        this.empphone = empphone;
    }

    public int getDptid() {
        return dptid;
    }

    public void setDptid(int dptid) {
        this.dptid = dptid;
    }

    // Getter and Setter for employee name
    public String getEmpname() {
        return empname;
    }

    public void setEmpname(String empname) {
        this.empname = empname;
    }

    // Getter and Setter for department name
    public String getDptname() {
        return dptname;
    }

    public void setDptname(String dptname) {
        this.dptname = dptname;
    }
}
