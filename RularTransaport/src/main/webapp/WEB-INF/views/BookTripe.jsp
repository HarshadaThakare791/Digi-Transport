<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List"%>
<%@ page import="com.Dao.TripDao"%>
<%@ page import="com.Dao.PassengerDao"%>
<%@ page import="com.harshada.model.Trip"%>
<%@ page import="com.harshada.model.Passenger"%>
<%@ page import="com.Dao.BookingDao" %>
<%@ page import="com.harshada.model.Booking" %>

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Digi Transport - Book Your Trip</title>
</head>
<body style="margin: 0; padding: 0; font-family: 'Poppins', sans-serif; background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); min-height: 100vh; padding: 40px 20px; box-sizing: border-box; position: relative; overflow-x: hidden;">

    <!-- Background transportation elements -->
    <img src="https://cdn-icons-png.flaticon.com/512/854/854878.png" alt="Route" style="position: absolute; width: 180px; bottom: 5%; left: 5%; opacity: 0.08; transform: rotate(-5deg); z-index: 0;">
    <img src="https://cdn-icons-png.flaticon.com/512/2784/2784487.png" alt="Bus" style="position: absolute; width: 150px; top: 15%; right: 8%; opacity: 0.08; transform: rotate(15deg); z-index: 0;">

    <div style="max-width: 1200px; margin: 0 auto; background: white; padding: 30px; border-radius: 15px; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1); position: relative; z-index: 1;">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
            <div>
                <h2 style="margin: 0; color: #2c3e50; font-size: 1.8rem; display: flex; align-items: center;">
                    <img src="https://cdn-icons-png.flaticon.com/512/2451/2451983.png" alt="Trip" style="width: 40px; height: 40px; margin-right: 15px;">
                    Book Your Journey
                </h2>
                <p style="margin: 5px 0 0; color: #7f8c8d; font-size: 0.95rem;">Find and book available trips</p>
            </div>
            <a href="PassengerDashboardOpen" style="text-decoration: none; color: #7f8c8d; font-size: 0.9rem; display: flex; align-items: center; background: rgba(52, 152, 219, 0.1); padding: 8px 15px; border-radius: 30px; transition: all 0.3s ease;">
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" viewBox="0 0 16 16" style="margin-right: 5px;">
                    <path fill-rule="evenodd" d="M15 8a.5.5 0 0 0-.5-.5H2.707l3.147-3.146a.5.5 0 1 0-.708-.708l-4 4a.5.5 0 0 0 0 .708l4 4a.5.5 0 0 0 .708-.708L2.707 8.5H14.5A.5.5 0 0 0 15 8z"/>
                </svg>
                Back to Dashboard
            </a>
        </div>

        <% 
            List<Trip> tripList = (List<Trip>) request.getAttribute("tripList");
            List<Booking> bookingList = (List<Booking>) request.getAttribute("bookingList");
            String loggedInPcontact = (String) session.getAttribute("Pcontact");
        %>

        <div style="overflow-x: auto;">
            <table style="width: 100%; border-collapse: separate; border-spacing: 0; border-radius: 10px; overflow: hidden;">
                <thead>
                    <tr style="background: linear-gradient(135deg, #4285f4, #34a853); color: white;">
                        <th style="padding: 15px; text-align: left; font-weight: 500;">Trip ID</th>
                        <th style="padding: 15px; text-align: left; font-weight: 500;">Date</th>
                        <th style="padding: 15px; text-align: left; font-weight: 500;">Driver Contact</th>
                        <th style="padding: 15px; text-align: left; font-weight: 500;">From</th>
                        <th style="padding: 15px; text-align: left; font-weight: 500;">To</th>
                        <th style="padding: 15px; text-align: left; font-weight: 500;">Departure</th>
                        <th style="padding: 15px; text-align: left; font-weight: 500;">Arrival</th>
                        <th style="padding: 15px; text-align: left; font-weight: 500;">Status</th>
                        <th style="padding: 15px; text-align: left; font-weight: 500;">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                    if (tripList != null) {
                        for (Trip t : tripList) {
                            boolean isBooked = false;
                            String status = "Available";
                            String buttonText = "Book Now";
                            String buttonClass = "book-btn";

                            if (bookingList != null) {
                                for (Booking b : bookingList) {
                                    if (b.getTid() == t.getTid() && b.getPcontact().equals(loggedInPcontact)) {
                                        isBooked = true;
                                        status = b.getStatus();
                                        buttonText = status.equals("Pending") ? "Pending" : "Booked";
                                        buttonClass = status.equals("Pending") ? "pending-btn" : "booked-btn";
                                        break;
                                    }
                                }
                            }
                    %>
                    <tr style="background: white; transition: all 0.3s ease;">
                        <td style="padding: 15px; border-bottom: 1px solid #eee; color: #2c3e50;"><%=t.getTid()%></td>
                        <td style="padding: 15px; border-bottom: 1px solid #eee; color: #2c3e50;"><%=t.getDate()%></td>
                        <td style="padding: 15px; border-bottom: 1px solid #eee; color: #2c3e50;"><%=t.getDcontact()%></td>
                        <td style="padding: 15px; border-bottom: 1px solid #eee; color: #2c3e50;"><%=t.getStartLocation()%></td>
                        <td style="padding: 15px; border-bottom: 1px solid #eee; color: #2c3e50;"><%=t.getEndLocation()%></td>
                        <td style="padding: 15px; border-bottom: 1px solid #eee; color: #2c3e50;"><%=t.getDepartureTime()%></td>
                        <td style="padding: 15px; border-bottom: 1px solid #eee; color: #2c3e50;"><%=t.getArrivalTime()%></td>
                        <td style="padding: 15px; border-bottom: 1px solid #eee; color: #2c3e50;"><%=status%></td>
                        <td style="padding: 15px; border-bottom: 1px solid #eee;">
                            <% if (!isBooked) { %>
                                <form action="BookTrip" method="post" style="margin: 0;">
                                    <input type="hidden" name="tid" value="<%=t.getTid()%>">
                                    <input type="hidden" name="pcontact" value="<%=loggedInPcontact%>">
                                    <button type="submit" style="background: #4285f4; color: white; border: none; padding: 8px 15px; border-radius: 4px; font-size: 0.85rem; cursor: pointer; transition: all 0.3s ease;">Book Now</button>
                                </form>
                            <% } else { %>
                                <span style="display: inline-block; background: <%=status.equals("Pending") ? "#fbbc05" : "#34a853"%>; color: white; padding: 8px 15px; border-radius: 4px; font-size: 0.85rem;">
                                    <%=buttonText%>
                                </span>
                            <% } %>
                        </td>
                    </tr>
                    <% 
                        } 
                    } 
                    %>
                </tbody>
            </table>
        </div>

        <% if (tripList == null || tripList.isEmpty()) { %>
            <div style="text-align: center; padding: 40px; color: #7f8c8d;">
                <img src="https://cdn-icons-png.flaticon.com/512/4076/4076478.png" alt="No trips" style="width: 80px; height: 80px; opacity: 0.5; margin-bottom: 15px;">
                <p style="font-size: 1.1rem; margin: 0;">No available trips found</p>
            </div>
        <% } %>
    </div>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        tr:hover {
            background-color: #f8f9fa !important;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.03);
        }
        
        .book-btn {
            background: #4285f4;
            color: white;
        }
        
        .pending-btn {
            background: #fbbc05;
            color: white;
        }
        
        .booked-btn {
            background: #34a853;
            color: white;
        }
        
        a:hover {
            background: rgba(52, 152, 219, 0.2) !important;
        }
        
        button:hover {
            opacity: 0.9;
            transform: translateY(-1px);
        }
    </style>
</body>
</html>