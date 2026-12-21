package com.Controllers;

import java.math.BigDecimal;

public class Salary {
    private int salid;
    private int empid;
    private BigDecimal basicsalary;
    private BigDecimal ot;
    private BigDecimal toatlsal;
    private String empName; 

    public Salary(int salid, int empid, BigDecimal basicsalary, BigDecimal ot, BigDecimal toatlsal) {
        this.salid = salid;
        this.empid = empid;
        this.basicsalary = basicsalary;
        this.ot = ot;
        this.toatlsal = toatlsal;
    }

    public int getSalid() {
        return salid;
    }

    public void setSalid(int salid) {
        this.salid = salid;
    }

    public int getEmpid() {
        return empid;
    }

    public void setEmpid(int empid) {
        this.empid = empid;
    }

    public BigDecimal getBasicsalary() {
        return basicsalary;
    }

    public void setBasicsalary(BigDecimal basicsalary) {
        this.basicsalary = basicsalary;
    }

    public BigDecimal getOt() {
        return ot;
    }

    public void setOt(BigDecimal ot) {
        this.ot = ot;
    }

    public BigDecimal getToatlsal() {
        return toatlsal;
    }

    public void setToatlsal(BigDecimal toatlsal) {
        this.toatlsal = toatlsal;
    }

    public String getEmpName() {
        return empName;
    }

    public void setEmpName(String empName) {
        this.empName = empName;
    }
}
