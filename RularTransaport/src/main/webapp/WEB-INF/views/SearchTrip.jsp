<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List"%>
<%@ page import="com.harshada.model.Trip"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Search Trips</title>
</head>
<body style="margin: 0; padding: 0; font-family: 'Poppins', sans-serif; background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); min-height: 100vh; position: relative; overflow-x: hidden;">

    <!-- Background transportation elements -->
    <img src="https://cdn-icons-png.flaticon.com/512/2784/2784487.png" alt="Bus" style="position: absolute; width: 180px; bottom: 5%; left: 5%; opacity: 0.08; transform: rotate(-15deg); z-index: 0;">
    <img src="https://cdn-icons-png.flaticon.com/512/2202/2202112.png" alt="Passenger" style="position: absolute; width: 150px; top: 15%; right: 8%; opacity: 0.08; transform: rotate(15deg); z-index: 0;">

    <div style="width: 90%; max-width: 1200px; margin: 40px auto; background: white; padding: 30px; border-radius: 15px; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1); position: relative; z-index: 1;">
        <h2 style="color: #2c3e50; text-align: center; margin-bottom: 30px; font-size: 1.8rem; position: relative; padding-bottom: 15px;">
            Search Trips
            <span style="position: absolute; bottom: 0; left: 50%; transform: translateX(-50%); width: 80px; height: 3px; background: linear-gradient(to right, #1a2980, #26d0ce); border-radius: 3px;"></span>
        </h2>

        <!-- Search Form -->
        <div style="background: rgba(255, 255, 255, 0.7); padding: 25px; border-radius: 10px; box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05); margin-bottom: 30px; border: 1px solid rgba(0, 0, 0, 0.1);">
            <form action="SearchTrip" method="post" style="display: flex; flex-wrap: wrap; gap: 15px; align-items: center;">
                <input type="text" name="startLocation" placeholder="Start Location" style="padding: 12px 15px; border: 1px solid rgba(0, 0, 0, 0.1); border-radius: 8px; flex: 1; min-width: 200px; font-family: 'Poppins', sans-serif; transition: all 0.3s ease;" onfocus="this.style.boxShadow='0 0 0 3px rgba(52, 152, 219, 0.3)'" onblur="this.style.boxShadow='none'">
                <input type="text" name="endLocation" placeholder="End Location" style="padding: 12px 15px; border: 1px solid rgba(0, 0, 0, 0.1); border-radius: 8px; flex: 1; min-width: 200px; font-family: 'Poppins', sans-serif; transition: all 0.3s ease;" onfocus="this.style.boxShadow='0 0 0 3px rgba(52, 152, 219, 0.3)'" onblur="this.style.boxShadow='none'">
                <input type="date" name="date" style="padding: 12px 15px; border: 1px solid rgba(0, 0, 0, 0.1); border-radius: 8px; flex: 1; min-width: 200px; font-family: 'Poppins', sans-serif; transition: all 0.3s ease;" onfocus="this.style.boxShadow='0 0 0 3px rgba(52, 152, 219, 0.3)'" onblur="this.style.boxShadow='none'">
                <input type="submit" value="Search" style="padding: 12px 25px; background: linear-gradient(to right, #1a2980, #26d0ce); color: white; border: none; border-radius: 8px; cursor: pointer; font-family: 'Poppins', sans-serif; font-weight: 500; transition: all 0.3s ease;" onmouseover="this.style.transform='translateY(-2px)'; this.style.boxShadow='0 5px 15px rgba(0, 0, 0, 0.1)'" onmouseout="this.style.transform='none'; this.style.boxShadow='none'">
            </form>
        </div>

        <% String error = (String) request.getAttribute("error"); %>
        <% if (error != null) { %>
            <div style="color: #e74c3c; text-align: center; margin: 20px 0; padding: 15px; background-color: rgba(231, 76, 60, 0.1); border-radius: 8px; border: 1px solid rgba(231, 76, 60, 0.2);"><%= error %></div>
        <% } %>

        <table style="width: 100%; border-collapse: collapse; margin: 30px 0; background: white; border-radius: 10px; overflow: hidden; box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);">
            <tr>
                <th style="padding: 15px; text-align: center; background: linear-gradient(to right, #1a2980, #26d0ce); color: white; font-weight: 500; text-transform: uppercase; font-size: 0.85rem; letter-spacing: 0.5px; border-bottom: 1px solid rgba(0, 0, 0, 0.05);">ID</th>
                <th style="padding: 15px; text-align: center; background: linear-gradient(to right, #1a2980, #26d0ce); color: white; font-weight: 500; text-transform: uppercase; font-size: 0.85rem; letter-spacing: 0.5px; border-bottom: 1px solid rgba(0, 0, 0, 0.05);">Trip Date</th>
                <th style="padding: 15px; text-align: center; background: linear-gradient(to right, #1a2980, #26d0ce); color: white; font-weight: 500; text-transform: uppercase; font-size: 0.85rem; letter-spacing: 0.5px; border-bottom: 1px solid rgba(0, 0, 0, 0.05);">Driver Contact</th>
                <th style="padding: 15px; text-align: center; background: linear-gradient(to right, #1a2980, #26d0ce); color: white; font-weight: 500; text-transform: uppercase; font-size: 0.85rem; letter-spacing: 0.5px; border-bottom: 1px solid rgba(0, 0, 0, 0.05);">Start Location</th>
                <th style="padding: 15px; text-align: center; background: linear-gradient(to right, #1a2980, #26d0ce); color: white; font-weight: 500; text-transform: uppercase; font-size: 0.85rem; letter-spacing: 0.5px; border-bottom: 1px solid rgba(0, 0, 0, 0.05);">End Location</th>
                <th style="padding: 15px; text-align: center; background: linear-gradient(to right, #1a2980, #26d0ce); color: white; font-weight: 500; text-transform: uppercase; font-size: 0.85rem; letter-spacing: 0.5px; border-bottom: 1px solid rgba(0, 0, 0, 0.05);">Departure Time</th>
                <th style="padding: 15px; text-align: center; background: linear-gradient(to right, #1a2980, #26d0ce); color: white; font-weight: 500; text-transform: uppercase; font-size: 0.85rem; letter-spacing: 0.5px; border-bottom: 1px solid rgba(0, 0, 0, 0.05);">Arrival Time</th>
                <th style="padding: 15px; text-align: center; background: linear-gradient(to right, #1a2980, #26d0ce); color: white; font-weight: 500; text-transform: uppercase; font-size: 0.85rem; letter-spacing: 0.5px; border-bottom: 1px solid rgba(0, 0, 0, 0.05);">Status</th>
                <th style="padding: 15px; text-align: center; background: linear-gradient(to right, #1a2980, #26d0ce); color: white; font-weight: 500; text-transform: uppercase; font-size: 0.85rem; letter-spacing: 0.5px; border-bottom: 1px solid rgba(0, 0, 0, 0.05);">Action</th>
            </tr>

            <%
            List<Trip> tripList = (List<Trip>) request.getAttribute("tripList");
            if (tripList != null && !tripList.isEmpty()) {
                for (Trip t : tripList) {
            %>
            <tr style="border-bottom: 1px solid rgba(0, 0, 0, 0.05);">
                <td style="padding: 15px; text-align: center;"><%= t.getTid() %></td>
                <td style="padding: 15px; text-align: center;"><%= t.getDate() %></td>
                <td style="padding: 15px; text-align: center;"><%= t.getDcontact() %></td>
                <td style="padding: 15px; text-align: center;"><%= t.getStartLocation() %></td>
                <td style="padding: 15px; text-align: center;"><%= t.getEndLocation() %></td>
                <td style="padding: 15px; text-align: center;"><%= t.getDepartureTime() %></td>
                <td style="padding: 15px; text-align: center;"><%= t.getArrivalTime() %></td>
                <td style="padding: 15px; text-align: center;"><%= t.getStatus() != null ? t.getStatus() : "Going" %></td>
                <td style="padding: 15px; text-align: center;"><a href="BookTripe?Tid=<%=t.getTid()%>" style="display: inline-block; padding: 8px 20px; background: linear-gradient(to right, #2ecc71, #27ae60); color: white; text-decoration: none; border-radius: 6px; font-weight: 500; transition: all 0.3s ease; font-size: 0.9rem;" onmouseover="this.style.transform='translateY(-2px)'; this.style.boxShadow='0 5px 10px rgba(46, 204, 113, 0.3)'" onmouseout="this.style.transform='none'; this.style.boxShadow='none'">Book Now</a></td>   
            </tr>
            <% }
            } else { %>
                <tr><td colspan="9" style="text-align: center; padding: 20px; color: #7f8c8d; font-style: italic;">No trips found. Please try different search criteria.</td></tr>
            <% } %>
        </table>

        <a href="PassengerDashboardOpen" style="display: inline-block; margin-top: 20px; padding: 10px 20px; color: #1a2980; text-decoration: none; border: 1px solid #1a2980; border-radius: 6px; transition: all 0.3s ease; font-weight: 500;" onmouseover="this.style.background='linear-gradient(to right, #1a2980, #26d0ce)'; this.style.color='white'; this.style.transform='translateY(-2px)'" onmouseout="this.style.background='none'; this.style.color='#1a2980'; this.style.transform='none'">Go to Dashboard</a>
    </div>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        @media (max-width: 768px) {
            .container {
                width: 95%;
                padding: 20px;
                margin: 20px auto;
            }
            
            .search-form {
                flex-direction: column;
                align-items: stretch;
            }
            
            table {
                display: block;
                overflow-x: auto;
            }
            
            th, td {
                padding: 10px 5px;
                font-size: 0.85rem;
            }
        }
    </style>
</body>
</html>