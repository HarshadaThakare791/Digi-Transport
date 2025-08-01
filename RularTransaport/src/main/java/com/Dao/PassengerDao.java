package com.Dao;

import java.util.List;
import com.harshada.model.Booking;
import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.harshada.model.Passenger;

@Component
public class PassengerDao {
	@Autowired
    private  HibernateTemplate hibernateTemplate;
	
	@Transactional
	public Passenger getPassengerByContact(String Pcontact) {
		String query = "from Passenger where Pcontact = :Pcontact";
		List<Passenger> list = (List<Passenger>) hibernateTemplate.findByNamedParam(query, "Pcontact", Pcontact);
		return list.isEmpty() ? null : list.get(0);
	}

	 
	@Transactional
	public String insert(Passenger passenger ) {
		 return(String) this.hibernateTemplate.save(passenger);
		 
		 }
	 
	@Transactional
	 public List<Passenger> getAllPassengers() {
        List<Passenger> passenger = this.hibernateTemplate.loadAll(Passenger.class);
        return passenger;
 }

	@Transactional
	 public void updatePassenger(Passenger passenger) {
         this.hibernateTemplate.update(passenger);
	}
         
	@Transactional
    public Passenger getDriver(String dcontact) {
        return hibernateTemplate.get(Passenger.class, dcontact);
    }
	@Transactional
	public int insertBooking(Booking booking) {
	    return (Integer) this.hibernateTemplate.save(booking);
	}
	
	 public HibernateTemplate getHibernateTemplate() {
		 return hibernateTemplate;
		 }
		public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		 this.hibernateTemplate = hibernateTemplate;
		 }
		
		@SuppressWarnings("unchecked")
		public List<Booking> getBookingsByPassenger(String Pcontact) {
		    String hql = "FROM Booking WHERE Pcontact = ?0";
		    return (List<Booking>) hibernateTemplate.find(hql, Pcontact);
		}
		
		
		


}

	

