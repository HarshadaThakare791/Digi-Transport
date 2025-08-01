package com.controller;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.Dao.DriverDao;
import com.Dao.PassengerDao;
import com.harshada.model.Driver;
import com.harshada.model.Passenger;

import java.util.List; 

@Controller
public class AdminController {

	ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");

	Driver driver = (Driver)context.getBean("driver", Driver.class);
	DriverDao driverDao = (DriverDao) context.getBean("driverDao", DriverDao.class);
	
	Passenger passenger = (Passenger) context.getBean("passenger", Passenger.class);
	PassengerDao passengerDao = (PassengerDao) context.getBean("passengerDao", PassengerDao.class);
	
	
	@RequestMapping("/AdminLoginOpen")
	public String openLogin()
	{
		return "AdminLogin";
	}


	@RequestMapping(value = "/AdminLogin", method = RequestMethod.POST)
	public String adminLogin(HttpServletRequest request, Model model) {
		String Aemail = request.getParameter("Aemail");
		String password = request.getParameter("password");

		if ("admin@gmail.com".equals(Aemail) && "admin".equals(password)) {
			return "AdminDashboard";
		} else {
			model.addAttribute("error", "Invalid username or password");
			return "AdminLogin";
		}
	}
	
	@RequestMapping("/AdminDashboardOpen")
	public String AdminDashboard() {
		return "AdminDashboard";
	}

	@RequestMapping("/AddDriverForm")
	public String showAddDriverForm() {
		return "AddDriver";
	}

	@RequestMapping(value ="/AddDriver", method = RequestMethod.POST)
	public String addDriver(HttpServletRequest request, Model model) {
		
		driver.setDname(request.getParameter("Dname"));
		driver.setDcontact(request.getParameter("Dcontact"));
		driver.setVehicle(request.getParameter("vehicle"));
		driver.setDemail(request.getParameter("Demail"));
		driver.setDpassword(request.getParameter("Dpassword"));
      
		driverDao.insert(driver);
		return "AddDriver";
		
	}
	 @RequestMapping("/viewDriver")
	    public String viewDriver(Model model) {
	        List<Driver> driverList = driverDao.getAllDrivers();
	        model.addAttribute("driver", driverList); 
	        return "viewDriver";
	 }
	 
	        @RequestMapping(path="/DeleteDriver")
	    	public String deleteAccount(HttpServletRequest request,  Model model)
	    	{
	    		String Dcontact =(request.getParameter("Dcontact"));
	    		driverDao.deleteDriver(Dcontact);
	    		return "redirect:/viewDriver";
	    	}
	        @GetMapping("/viewPassenger")
	        public String viewPassengers(Model model) {
	            List<Passenger> list = passengerDao.getAllPassengers(); 
	            model.addAttribute("passengers", list);
	            return "viewPassenger"; 
	        }

}


