package com.harshada.model;

import javax.persistence.Entity;

import javax.persistence.Id;

import org.springframework.stereotype.Component;

@Entity
@Component
public class Driver {
	
	
    @Id
    private String Dcontact;
    private String Dname;
    private String vehicle;
    private String Demail;
    private String Dpassword;
	
	 public Driver() {
		super();
		// TODO Auto-generated constructor stub
	}
	
	public Driver(String dname, String dcontact, String vehicle, String demail, String dpassword) {
		super();
		Dname = dname;
		Dcontact = dcontact;
		this.vehicle = vehicle;
		Demail = demail;
		Dpassword = dpassword;
	}

	@Override
	public String toString() {
		return "Driver [Dname=" + Dname + ", Dcontact=" + Dcontact + ", vehicle=" + vehicle + ", Demail=" + Demail
				+ ", Dpassword=" + Dpassword + "]";
	}
	public String getDname() {
		return Dname;
	}
	public void setDname(String dname) {
		Dname = dname;
	}
	public String getDcontact() {
		return Dcontact;
	}
	public void setDcontact(String dcontact) {
		Dcontact = dcontact;
	}
	public String getVehicle() {
		return vehicle;
	}
	public void setVehicle(String vehicle) {
		this.vehicle = vehicle;
	}
	public String getDemail() {
		return Demail;
	}
	public void setDemail(String demail) {
		Demail = demail;
	}
	public String getDpassword() {
		return Dpassword;
	}
	public void setDpassword(String dpassword) {
		Dpassword = dpassword;
	}
	
}
