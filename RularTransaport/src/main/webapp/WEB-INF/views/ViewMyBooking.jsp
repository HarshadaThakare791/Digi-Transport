<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.harshada.model.Booking" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>My Bookings - Digi Transport</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            position: relative;
            overflow-x: hidden;
        }

        /* Background elements */
        .bg-icon {
            position: absolute;
            opacity: 0.08;
            z-index: 0;
        }
        
        .bg-bus {
            width: 180px;
            bottom: 5%;
            left: 5%;
            transform: rotate(-15deg);
        }
        
        .bg-passenger {
            width: 150px;
            top: 15%;
            right: 8%;
            transform: rotate(15deg);
        }

        /* Main container */
        .container {
            width: 90%;
            max-width: 1200px;
            margin: 40px auto;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            position: relative;
            z-index: 1;
        }

        /* Header */
        .page-header {
            color: #2c3e50;
            text-align: center;
            margin-bottom: 30px;
            font-size: 1.8rem;
            position: relative;
            padding-bottom: 15px;
        }

        .page-header:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background: linear-gradient(to right, #1a2980, #26d0ce);
            border-radius: 3px;
        }

        /* Table styling */
        .bookings-table {
            width: 100%;
            border-collapse: collapse;
            margin: 30px 0;
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }

        .bookings-table th, 
        .bookings-table td {
            padding: 15px;
            text-align: center;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
        }

        .bookings-table th {
            background: linear-gradient(to right, #1a2980, #26d0ce);
            color: white;
            font-weight: 500;
            text-transform: uppercase;
            font-size: 0.85rem;
            letter-spacing: 0.5px;
        }

        .bookings-table tr:nth-child(even) {
            background-color: rgba(245, 247, 250, 0.5);
        }

        .bookings-table tr:hover {
            background-color: rgba(195, 207, 226, 0.3);
        }

        /* Status classes */
        .status-pending {
            color: #f39c12;
            font-weight: 500;
        }
        
        .status-confirmed {
            color: #2ecc71;
            font-weight: 500;
        }
        
        .status-cancelled {
            color: #e74c3c;
            font-weight: 500;
        }

        /* Empty state */
        .no-bookings {
            text-align: center;
            padding: 20px;
            color: #7f8c8d;
            font-style: italic;
        }

        /* Navigation */
        .dashboard-link {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            color: #1a2980;
            text-decoration: none;
            border: 1px solid #1a2980;
            border-radius: 6px;
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .dashboard-link:hover {
            background: linear-gradient(to right, #1a2980, #26d0ce);
            color: white;
            transform: translateY(-2px);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                width: 95%;
                padding: 20px;
                margin: 20px auto;
            }
            
            .bookings-table {
                display: block;
                overflow-x: auto;
            }
            
            .bookings-table th, 
            .bookings-table td {
                padding: 10px 5px;
                font-size: 0.85rem;
            }
        }
    </style>
</head>
<body>
    <!-- Background transportation elements -->
    <img src="https://cdn-icons-png.flaticon.com/512/2784/2784487.png" alt="Bus" class="bg-icon bg-bus">
    <img src="https://cdn-icons-png.flaticon.com/512/2202/2202112.png" alt="Passenger" class="bg-icon bg-passenger">

    <div class="container">
        <h2 class="page-header">Your Bookings</h2>
        
        <table class="bookings-table">
            <tr>
                <th>Booking ID</th>
                <th>Trip ID</th>
                <th>Driver Contact</th>
                <th>Status</th>
                <th>Date</th>
            </tr>
            <%
                List<Booking> bookingList = (List<Booking>) request.getAttribute("bookingList");
                if (bookingList != null && !bookingList.isEmpty()) {
                    for (Booking b : bookingList) {
                        String statusClass = "";
                        if (b.getStatus() != null) {
                            if (b.getStatus().equalsIgnoreCase("Pending")) {
                                statusClass = "status-pending";
                            } else if (b.getStatus().equalsIgnoreCase("Confirmed")) {
                                statusClass = "status-confirmed";
                            } else if (b.getStatus().equalsIgnoreCase("Cancelled")) {
                                statusClass = "status-cancelled";
                            }
                        }
            %>
            <tr>
                <td><%= b.getBid() %></td>
                <td><%= b.getTid() %></td>
                <td><%= b.getDcontact() %></td>
                <td class="<%= statusClass %>"><%= b.getStatus() %></td>
                <td><%= b.getBdate() %></td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="5" class="no-bookings">No bookings found.</td>
            </tr>
            <%
                }
            %>
        </table>
        
        <a href="PassengerDashboardOpen" class="dashboard-link">Back to Dashboard</a>
    </div>
</body>
</html>