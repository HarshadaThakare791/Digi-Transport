package com.Dao;
import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;
import com.harshada.model.*;

@Component
public class DriverDao {

	@Autowired
    private HibernateTemplate hibernateTemplate;
	 
	@Transactional
	public void insert(Driver driver ) {
		 this.hibernateTemplate.save(driver);
		 }
	
	@Transactional
	 public Driver getDriver(String Dcontact) {
		 Driver driver = this.hibernateTemplate.get(Driver.class, Dcontact);
	 return driver;
	 }
	 
	@Transactional
	 public List<Driver> getAllDrivers() {
        List<Driver> driver = this.hibernateTemplate.loadAll(Driver.class);
        return driver;
 }

	@Transactional
	public void deleteDriver(String Dcontact) {
		Driver driver = this.hibernateTemplate.get(Driver.class, Dcontact);
        this.hibernateTemplate.delete(driver);
    }
	@Transactional
	 public void updateDriver(Driver driver) {
         this.hibernateTemplate.update(driver);
	}
         
	@Transactional
    public Driver getDname(String dname) {
        return hibernateTemplate.get(Driver.class, dname);
    }
	
	 public HibernateTemplate getHibernateTemplate() {
		 return hibernateTemplate;
		 }
	 @Transactional
	 public Driver getDriverByContact(String Dcontact) {
		    String query = "from Driver where Dcontact = :Dcontact";
		    List<Driver> list = (List<Driver>) hibernateTemplate.findByNamedParam(query, "Dcontact", Dcontact);

		    if (!list.isEmpty()) {
		        return list.get(0); 
		    }
		    return null; 
		}
	 
		public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		 this.hibernateTemplate = hibernateTemplate;
		 }

		public Driver validateDriver(String dcontact, String password) {
			// TODO Auto-generated method stub
			return null;
		}
	
}
