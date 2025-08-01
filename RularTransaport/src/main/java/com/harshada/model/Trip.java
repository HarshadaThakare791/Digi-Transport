package com.harshada.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

import org.springframework.stereotype.Component;

@Entity
@Component
public class Trip{
	
@Id
@GeneratedValue(strategy = GenerationType.IDENTITY)
private int Tid;
private String date ;
private String StartLocation ;
private String EndLocation ;
private String Dcontact;
private String departureTime;
private String arrivalTime;
private String status; 

public int getTid() {
	return Tid;
}
public void setTid(int tid) {
	Tid = tid;
}
public String getDate() {
	return date;
}
public void setDate(String date) {
	this.date = date;
}
public String getStartLocation() {
	return StartLocation;
}
public void setStartLocation(String startLocation) {
	StartLocation = startLocation;
}
public String getEndLocation() {
	return EndLocation;
}
public void setEndLocation(String endLocation) {
	EndLocation = endLocation;
}
public String getDcontact() {
	return Dcontact;
}
public void setDcontact(String dcontact) {
	Dcontact = dcontact;
}
public String getDepartureTime() {
	return departureTime;
}
public void setDepartureTime(String departureTime) {
	this.departureTime = departureTime;
}
public String getArrivalTime() {
	return arrivalTime;
}
public void setArrivalTime(String arrivalTime) {
	this.arrivalTime = arrivalTime;
}
public String getStatus() {
    return status;
}

public void setStatus(String status) {
    this.status = status;
}

@Override
public String toString() {
    return "Trip [Tid=" + Tid + ", date=" + date + ", StartLocation=" + StartLocation + ", EndLocation=" + EndLocation
            + ", Dcontact=" + Dcontact + ", departureTime=" + departureTime + ", arrivalTime=" + arrivalTime
            + ", status=" + status + "]";
}

public Trip(int tid, String date, String startLocation, String endLocation, String dcontact, String departureTime,
		String arrivalTime) {
	super();
	Tid = tid;
	this.date = date;
	StartLocation = startLocation;
	EndLocation = endLocation;
	Dcontact = dcontact;
	this.departureTime = departureTime;
	this.arrivalTime = arrivalTime;
}
public Trip() {
	super();
	// TODO Auto-generated constructor stub
}

}