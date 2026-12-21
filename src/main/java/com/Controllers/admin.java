package com.Controllers;

public class admin {
	private int ad_id;
	private String email;
	private String password;
	public admin(int ad_id, String email, String password) {
		this.ad_id = ad_id;
		this.email = email;
		this.password = password;
	}
	public int getAd_id() {
		return ad_id;
	}
	public void setAd_id(int ad_id) {
		this.ad_id = ad_id;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	
	
}
