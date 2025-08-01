package com.harshada.model;

import javax.persistence.Entity;
import javax.persistence.Id;

import org.springframework.stereotype.Component;

@Entity
@Component
public class Passenger {
@Id	
private String Pcontact;
private String Pname;
private String Paddress;
public String getPcontact() {
	return Pcontact;
}
public void setPcontact(String pcontact) {
	Pcontact = pcontact;
}
public String getPname() {
	return Pname;
}
@Override
public String toString() {
	return "Passenger [Pcontact=" + Pcontact + ", Pname=" + Pname + ", Paddress=" + Paddress + ", Pemail=" + Pemail
			+ ", password=" + password + "]";
}
public void setPname(String pname) {
	Pname = pname;
}
public String getPaddress() {
	return Paddress;
}
public void setPaddress(String paddress) {
	Paddress = paddress;
}
public String getPemail() {
	return Pemail;
}
public void setPemail(String pemail) {
	Pemail = pemail;
}
public String getPassword() {
	return password;
}
public void setPassword(String password) {
	this.password = password;
}
public Passenger(String pcontact, String pname, String paddress, String pemail, String password) {
	super();
	Pcontact = pcontact;
	Pname = pname;
	Paddress = paddress;
	Pemail = pemail;
	this.password = password;
}
public Passenger() {
	super();
	// TODO Auto-generated constructor stub
}
private String Pemail;
private String password;

}

