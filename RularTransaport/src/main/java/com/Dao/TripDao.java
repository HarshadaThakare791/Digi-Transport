package com.Dao;

import java.io.Serializable;
import java.util.List;

import javax.transaction.Transactional;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.harshada.model.Driver;
import com.harshada.model.Passenger;
import com.harshada.model.Trip;

@Component
public class TripDao {
	
	@Autowired
    private HibernateTemplate hibernateTemplate;
	 
	 
	@Transactional
	public String insert(Trip trip) {
	    Serializable id = this.hibernateTemplate.save(trip);  
	    return id.toString(); 
	}
	
	 
	@Transactional
	 public List<Trip> getAllTrips() {
        List<Trip> trip = this.hibernateTemplate.loadAll(Trip.class);
        return trip;
 }

	@Transactional
	public void deleteTrip(int Tid) {
		Trip trip = this.hibernateTemplate.get(Trip.class, Tid);
        this.hibernateTemplate.delete(trip);
    }
	@Transactional
	 public void updateTrip(Trip trip) {
         this.hibernateTemplate.update(trip);
	}
         
	@Transactional
    public Trip getTrip(int Tid) {
        return hibernateTemplate.get(Trip.class, Tid);
    }
	
	@Transactional
	public Trip getTripById(int Tid) {
	    return hibernateTemplate.get(Trip.class, Tid);
	}
	 public HibernateTemplate getHibernateTemplate() {
		 return hibernateTemplate;
		 }
	 
		public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		 this.hibernateTemplate = hibernateTemplate;
		 }
		
		@SuppressWarnings("unchecked")
		public List<Trip> searchTrip(String startLocation, String endLocation, String date) {
		    String hql = "FROM Trip WHERE startLocation = ?0 AND endLocation = ?1 AND date = ?2 AND (status IS NULL OR status = 'Going')";
		    return (List<Trip>) hibernateTemplate.find(hql, startLocation, endLocation, date);
		}
		@SuppressWarnings("unchecked")
		public List<Trip> getTripsByDriverContact(String dcontact) {
		    String hql = "FROM Trip WHERE dcontact = ?0";
		    return (List<Trip>) hibernateTemplate.find(hql, dcontact);
		}
		
		
}




