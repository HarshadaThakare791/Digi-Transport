package com.Dao;

import java.util.List;

import javax.transaction.Transactional;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.harshada.model.Booking;
import com.harshada.model.Driver;
import com.harshada.model.Passenger;


@Component
public class BookingDao {

	@Autowired
	private HibernateTemplate hibernateTemplate;

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
	

	@Transactional
	public void deleteBooking(int Bid) {
		Booking booking = this.hibernateTemplate.get(Booking.class, Bid);
		this.hibernateTemplate.delete(booking);
	}

	@Transactional
	public void updateBooking(Booking booking) {
		this.hibernateTemplate.update(booking);
	}

	@Transactional
	public Booking getBooking(int Bid) {
		return hibernateTemplate.get(Booking.class, Bid);
	}

	@Transactional
	public List<Booking> getAllBookings() {
		List<Booking> booking = this.hibernateTemplate.loadAll(Booking.class);
		return booking;
	}

	@Transactional
	public void updateStatus(int Bid, String newStatus) {
	    Booking booking = hibernateTemplate.get(Booking.class, Bid);
	    if (booking != null) 
	    	booking.setStatus(newStatus);
	        hibernateTemplate.update(booking);
	    }
	@Transactional
	public List<Booking> getBookingsByDriverContact(String Dcontact) {
	    System.out.println("BookingDao: getting bookings for " + Dcontact);  
	    String query = "from Booking where Dcontact = :Dcontact";
	    List<Booking> list = (List<Booking>) hibernateTemplate.findByNamedParam(query, "Dcontact", Dcontact); 
	    System.out.println("BookingDao: Found " + list.size() + " bookings for Dcontact " + Dcontact);

	    return list;
	}
	


	}