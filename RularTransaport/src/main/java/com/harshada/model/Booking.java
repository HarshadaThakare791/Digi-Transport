package com.harshada.model;

import java.util.Date;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

import org.springframework.stereotype.Component;

@Entity
@Component
public class Booking {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int Bid;
	private String Pcontact ;
	private String Dcontact ;
	private int Tid ;
	private String Bdate ;
	private String Status ;
	public int getBid() {
		return Bid;
	}
	public void setBid(int bid) {
		Bid = bid;
	}
	public String getPcontact() {
		return Pcontact;
	}
	public void setPcontact(String pcontact) {
		Pcontact = pcontact;
	}
	public String getDcontact() {
		return Dcontact;
	}
	public void setDcontact(String dcontact) {
		Dcontact = dcontact;
	}
	public int getTid() {
		return Tid;
	}
	public void setTid(int tid) {
		Tid = tid;
	}
	public String getBdate() {
		return Bdate;
	}
	public void setBdate(String date) {
		Bdate = date;
	}
	public String getStatus() {
		return Status;
	}
	public void setStatus(String status) {
		Status = status;
	}
	public Booking() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Booking(int bid, String pcontact, String dcontact, int tid, String bdate, String status) {
		super();
		Bid = bid;
		Pcontact = pcontact;
		Dcontact = dcontact;
		Tid = tid;
		Bdate = bdate;
		Status = status;
	}
	@Override
	public String toString() {
		return "Booking [Bid=" + Bid + ", Pcontact=" + Pcontact + ", Dcontact=" + Dcontact + ", Tid=" + Tid + ", Bdate="
				+ Bdate + ", Status=" + Status + "]";
	}
	
}
