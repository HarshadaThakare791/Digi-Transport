package com.controller;

import java.util.Date;
import java.text.SimpleDateFormat;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.Dao.BookingDao;
import com.Dao.DriverDao;
import com.Dao.PassengerDao;
import com.Dao.TripDao;
import com.harshada.model.Booking;
import com.harshada.model.Driver;
import com.harshada.model.Passenger;
import com.harshada.model.Trip;

@Controller 

public class PassengerController {

	
	ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
    
	Passenger passenger = (Passenger)context.getBean("passenger", Passenger.class);
	PassengerDao passengerDao = (PassengerDao) context.getBean("passengerDao", PassengerDao.class);
	
	Driver driver = (Driver) context.getBean("driver", Driver.class);
	DriverDao driverDao = (DriverDao) context.getBean("driverDao", DriverDao.class);
	
	Trip trip = (Trip)context.getBean("trip", Trip.class);
	TripDao tripDao = (TripDao) context.getBean("tripDao", TripDao.class);
	
	Booking booking = (Booking)context.getBean("booking", Booking.class);
	BookingDao bookingDao = (BookingDao) context.getBean("bookingDao", BookingDao.class);
	
	@RequestMapping(value="/PassengerLoginOpen")
	public String openLogin()
	{
		return "PassengerLogin";
	}
	
	@RequestMapping(value = "/PassengerLogin", method = RequestMethod.POST)
	public String loginPassenger(HttpServletRequest request, Model model) {
	    String Pcontact = request.getParameter("Pcontact");
	    String password = request.getParameter("password");

	    Passenger passenger = passengerDao.getPassengerByContact(Pcontact);

	    if (passenger != null && passenger.getPassword().equals(password)) {
	    	request.getSession().setAttribute("Pcontact", Pcontact);
	    	
	        model.addAttribute("passenger", passenger);
	        request.getSession().setAttribute("loggedInPassenger", passenger);
	        return "PassengerDashboard";
	    } else {
	      
	        model.addAttribute("error", "Invalid contact or password");
	        return "PassengerLogin"; 
	    }
	}
	
	@RequestMapping("/PassengerDashboardOpen")
	public String DashboardOpen()
	{
		return "PassengerDashboard";
	}

	
	 @RequestMapping(value = "/PassengerRegisterOpen")
	 public String showPassengerRegisterOpen() {
	     return "PassengerRegister";  
	 }
	 

		@RequestMapping(value = "/PassengerRegister", method = RequestMethod.POST)
		public String addPassenger(HttpServletRequest request, Model model) {
	      
			passenger.setPname(request.getParameter("Pname"));
			passenger.setPcontact(request.getParameter("Pcontact"));
			passenger.setPaddress(request.getParameter("Paddress"));
			passenger.setPemail(request.getParameter("Pemail"));
			passenger.setPassword(request.getParameter("password"));
			
			
			passengerDao.insert(passenger);
			return "redirect:/PassengerLoginOpen";

		}
		@RequestMapping(value="/SearchTripOpen")
		public String SearchTripOpen()
		{
			return "SearchTrip";
		}
		@RequestMapping(value = "/SearchTrip", method = RequestMethod.POST)
		public String searchTrip(HttpServletRequest request, Model model) {
		    String startLocation = request.getParameter("startLocation");
		    String endLocation = request.getParameter("endLocation");
		    String date = request.getParameter("date");

		    List<Trip> trips = tripDao.searchTrip(startLocation, endLocation, date);

		    if (trips.isEmpty()) {
		        request.setAttribute("error", "No trips found for the given criteria.");
		    }

		    request.setAttribute("tripList", trips);
		    return "SearchTrip";  
		}


	
		@RequestMapping(value = "/BookTripe", method = RequestMethod.GET) 
		public String bookTrip(HttpServletRequest request, Model model) {
			
			
		    String Pcontact = (String) request.getSession().getAttribute("Pcontact"); 
		    System.out.println("Passenger Contact: " + Pcontact); 
		        
		    int Tid = Integer.parseInt(request.getParameter("Tid"));
		    
		    Trip trip = tripDao.getTripById(Tid);
		    String Dcontact = trip.getDcontact();
		    
		    Booking booking = new Booking();
		    booking.setPcontact(Pcontact);
		    booking.setDcontact(Dcontact); 
		    booking.setTid(Tid);
		    booking.setBdate(new SimpleDateFormat("yyyy-MM-dd").format(new Date()));
		    booking.setStatus("Pending");

		    passengerDao.insertBooking(booking);

		    model.addAttribute("msg", "Booking successful! Status: Pending");
		    return "SearchTrip"; 
		}
		
		
		@RequestMapping("/PassengerUpdateBookingStatus")
		public String updateBookingStatus(HttpServletRequest request) {
		    int Bid = Integer.parseInt(request.getParameter("Bid"));
		    String status = request.getParameter("status");

		    Booking booking = bookingDao.getBooking(Bid);
		    if (booking != null) {
		        booking.setStatus(status);
		        bookingDao.updateBooking(booking);
		    }
		    return "redirect:/BookTripe";
		}
		@RequestMapping("/ViewMyBooking")
		public String viewMyBookings(HttpServletRequest request, Model model) {
		    String Pcontact = (String) request.getSession().getAttribute("Pcontact");
		    List<Booking> bookingList = passengerDao.getBookingsByPassenger(Pcontact);

		    model.addAttribute("bookingList", bookingList);
		    return "ViewMyBooking";
		}
		
		@RequestMapping(value = "/PassengerPassOpen")
		public String openPassengerPasswordPage() {
		    return ".PassengerPass"; 
		}

		@RequestMapping(value = "/.PassengerPass", method = RequestMethod.POST)
		public String changePassengerPassword(HttpServletRequest request, Model model) {
		    String Pcontact = request.getParameter("Pcontact");
		    String newPassword = request.getParameter("newPassword");

		    Passenger passenger = passengerDao.getPassengerByContact(Pcontact);

		    if (passenger != null) {
		        passenger.setPassword(newPassword);
		        passengerDao.updatePassenger(passenger);
		        model.addAttribute("message", "Password changed successfully!");
		    } else {
		        model.addAttribute("error", "Invalid contact number!");
		    }

		    return ".PassengerPass"; 
		}


		
}

