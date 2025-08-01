package com.controller;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.Dao.BookingDao;
import com.Dao.DriverDao;
import com.Dao.PassengerDao;
import com.Dao.TripDao;
import com.harshada.model.Booking;
import com.harshada.model.Driver;
import com.harshada.model.Passenger;
import com.harshada.model.Trip;

@Controller
public class DriverController {
	ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");

	Driver driver = (Driver) context.getBean("driver", Driver.class);
	DriverDao driverDao = (DriverDao) context.getBean("driverDao", DriverDao.class);

	Trip trip = (Trip) context.getBean("trip", Trip.class);
	TripDao tripDao = (TripDao) context.getBean("tripDao", TripDao.class);

	Passenger passenger = (Passenger) context.getBean("passenger", Passenger.class);
	PassengerDao passengerDao = (PassengerDao) context.getBean("passengerDao", PassengerDao.class);

	Booking booking = (Booking)context.getBean("booking", Booking.class);
	BookingDao bookingDao = (BookingDao) context.getBean("bookingDao", BookingDao.class);
	
	@RequestMapping(value = "/DriverLoginOpen")
	public String openLogin() {
		return "DriverLogin";
	}
	@RequestMapping(value = "/DriverDashboardOpen")
	public String openDashboard() {
		return "DriverDashboard";
	}
	@RequestMapping(value = "/DriverLogin", method = RequestMethod.POST)
	public String loginDriver(HttpServletRequest request, Model model) {
		String Dcontact = request.getParameter("Dcontact");
		String password = request.getParameter("password");

		Driver driver = driverDao.getDriverByContact(Dcontact);

		if (driver != null && driver.getDpassword().equals(password)) {
			 request.getSession().setAttribute("Dcontact", driver.getDcontact());

			
			model.addAttribute("driver", driver);
			request.getSession().setAttribute("loggedInDriver", driver);
			return "DriverDashboard";
		} else {

			model.addAttribute("error", "Invalid contact or password");
			return "DriverLogin";
		}
	}

	@RequestMapping(value = "/AddTripForm")
	public String showAddDriverForm() {
		return "AddTrip";
	}

	@RequestMapping(value = "/AddTrip", method = RequestMethod.POST)
	public String addDriver(HttpServletRequest request, Model model) {
		int Tid = 0;

		String date = request.getParameter("date");
		String startLocation = request.getParameter("StartLocation");
		String endLocation = request.getParameter("EndLocation");
		String departureTime = request.getParameter("departureTime");
		String arrivalTime = request.getParameter("arrivalTime");

		Driver loggedInDriver = (Driver) request.getSession().getAttribute("loggedInDriver");

		if (loggedInDriver == null) {
			return "redirect:/DriverLoginOpen";
		}

		String Dcontact = loggedInDriver.getDcontact();
		trip.setDate(date);
		trip.setStartLocation(startLocation);
		trip.setEndLocation(endLocation);
		trip.setDepartureTime(departureTime);
		trip.setArrivalTime(arrivalTime);
		trip.setDcontact(Dcontact);

		String i = (tripDao.insert(trip));

		if (i != null && !i.isEmpty()) {

			return "redirect:viewTrip";
		} else {
			return "AddTrip";
		}

	}

	@RequestMapping("/viewTrip")
	public String viewTrip(HttpServletRequest request, Model model) {
	    Driver loggedInDriver = (Driver) request.getSession().getAttribute("loggedInDriver");
	    
	    if (loggedInDriver == null) {
	        return "redirect:/DriverLoginOpen";
	    }

	    String dcontact = loggedInDriver.getDcontact();
	    List<Trip> tripList = tripDao.getTripsByDriverContact(dcontact);
	    model.addAttribute("trip", tripList);

	    return "viewTrip";
	}

	@RequestMapping(path = "/DeleteTrip")
	public String deleteAccount(HttpServletRequest request, Model model) {
		int Tid = (Integer.parseInt(request.getParameter("Tid")));
		tripDao.deleteTrip(Tid);
		return "redirect:/viewTrip";
	}
	
	
	@RequestMapping("/CancelTrip")
	public String cancelTrip(HttpServletRequest request) {
	    int Tid = Integer.parseInt(request.getParameter("Tid"));
	    Trip trip = tripDao.getTripById(Tid);
	    if (trip != null) {
	        trip.setStatus("Cancelled");
	        tripDao.updateTrip(trip);
	    }
	    return "redirect:/viewTrip";
	}
	
	@RequestMapping(value="/ForgetPassengerPasswordOpen")
	public String ForgetPassengerPasswordOpen()
	{
		return "ForgetPassengerPassword";
	}
	
	
	@RequestMapping(value = "/viewPassengerRequestOpen")
	public String viewRequest() {
	    return "viewPassengerRequest";
	}

	@RequestMapping("/viewPassengerRequest")
	public String getBookingByDriverContact(HttpServletRequest request, Model model) {
	    String Dcontact = (String) request.getSession().getAttribute("Dcontact"); 
	    System.out.println("Dcontact from session: " + Dcontact);

	    if (Dcontact == null) {
	        System.out.println("Dcontact is null! Redirecting...");
	        return "redirect:/DriverDashboardOpen";
	    }

	    List<Booking> bookingList = bookingDao.getBookingsByDriverContact(Dcontact);
	    System.out.println("Fetched bookings: " + bookingList.size());  

	    for (Booking b : bookingList) {
	        System.out.println(b);
	    }

	    model.addAttribute("bookingRequests", bookingList);
	    return "viewPassengerRequest";
	}

	@RequestMapping("/acceptBooking")
	public String acceptBooking(@RequestParam("Bid") int Bid) {
	    bookingDao.updateStatus(Bid, "Accepted");
	    return "redirect:/viewPassengerRequest";
	}

	@RequestMapping("/rejectBooking")
	public String rejectBooking(@RequestParam("Bid") int Bid) {
	    bookingDao.updateStatus(Bid, "Rejected");
	    return "redirect:/viewPassengerRequest";
	    
	}
	
	
	@RequestMapping(value="/DriverPassOpen")
	public String ForgetDriver()
	{
		return "DriverPass";
	}
	
	@RequestMapping(value = "/DriverPass", method = RequestMethod.POST)
	public String changePassword(HttpServletRequest request, Model model) {
	    String Dcontact = request.getParameter("Dcontact");
	    String newPassword = request.getParameter("newPassword");

	    Driver driver = driverDao.getDriverByContact(Dcontact);

	    if (driver != null) {
	        driver.setDpassword(newPassword); 
	        driverDao.updateDriver(driver);   
	        model.addAttribute("message", "Password changed successfully!");
	    } else {
	        model.addAttribute("error", "Invalid contact number!");
	    }

	    return "DriverPass"; 
	}



	
}