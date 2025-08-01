<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List"%>
<%@ page import="com.Dao.TripDao"%>
<%@ page import="com.Dao.BookingDao"%>
<%@ page import="com.harshada.model.Trip"%>
<%@ page import="com.harshada.model.Booking"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>All Trips - Digi Transport</title>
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
        
        .bg-driver {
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
        .trips-table {
            width: 100%;
            border-collapse: collapse;
            margin: 30px 0;
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }

        .trips-table th, 
        .trips-table td {
            padding: 15px;
            text-align: center;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
        }

        .trips-table th {
            background: linear-gradient(to right, #1a2980, #26d0ce);
            color: white;
            font-weight: 500;
            text-transform: uppercase;
            font-size: 0.85rem;
            letter-spacing: 0.5px;
        }

        .trips-table tr:nth-child(even) {
            background-color: rgba(245, 247, 250, 0.5);
        }

        .trips-table tr:hover {
            background-color: rgba(195, 207, 226, 0.3);
        }

        /* Status classes */
        .status-going {
            color: #34a853;
            font-weight: 600;
        }
        
        .status-cancelled {
            color: #ea4335;
            font-weight: 600;
        }

        /* Action links */
        .action-link {
            padding: 8px 15px;
            border-radius: 6px;
            display: inline-block;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
            font-size: 0.9rem;
        }
        
        .cancel-link {
            background: linear-gradient(to right, #fbbc05, #e8ac04);
            color: #202124;
        }
        
        .cancel-link:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 10px rgba(251, 188, 5, 0.3);
        }
        
        .delete-link {
            background: linear-gradient(to right, #ea4335, #d33426);
            color: white;
        }
        
        .delete-link:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 10px rgba(234, 67, 53, 0.3);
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
            
            .trips-table {
                display: block;
                overflow-x: auto;
            }
            
            .trips-table th, 
            .trips-table td {
                padding: 10px 5px;
                font-size: 0.85rem;
            }
        }
    </style>
</head>
<body>
    <!-- Background transportation elements -->
    <img src="https://cdn-icons-png.flaticon.com/512/2784/2784487.png" alt="Bus" class="bg-icon bg-bus">
    <img src="https://cdn-icons-png.flaticon.com/512/3069/3069172.png" alt="Driver" class="bg-icon bg-driver">

    <div class="container">
        <h2 class="page-header">All Trips</h2>
        
        <table class="trips-table">
            <tr>
                <th>ID</th>
                <th>Trip Date</th>
                <th>Contact</th>
                <th>Start Location</th>
                <th>End Location</th>
                <th>Departure Time</th>
                <th>Arrival time</th>
                <th>Status</th>
                <th>Action</th>
                <th>Delete</th>
            </tr>

            <%
                List<Trip> tripList = (List<Trip>) request.getAttribute("trip");
                if (tripList != null) {
                    for (Trip t : tripList) {
                        String statusClass = t.getStatus() != null && t.getStatus().equals("Cancelled") 
                            ? "status-cancelled" : "status-going";
            %>
            <tr>
                <td><%=t.getTid()%></td>
                <td><%=t.getDate()%></td>
                <td><%=t.getDcontact()%></td>
                <td><%=t.getStartLocation()%></td>
                <td><%=t.getEndLocation()%></td>
                <td><%=t.getDepartureTime()%></td>
                <td><%=t.getArrivalTime()%></td>    
                <td class="<%= statusClass %>">
                    <%= t.getStatus() != null ? t.getStatus() : "Going" %>
                </td>
                <td>
                    <% if ("Cancelled".equals(t.getStatus())) { %>
                        <span class="status-cancelled">Cancelled</span>
                    <% } else { %>
                        <a href="CancelTrip?Tid=<%=t.getTid()%>" class="action-link cancel-link">Cancel</a>
                    <% } %>
                </td>    
                <td>
                    <a href="DeleteTrip?Tid=<%=t.getTid()%>" class="action-link delete-link">Delete</a>
                </td>
            </tr>
            <%
                    }
                }
            %>
        </table>
        
        <div style="text-align: center;">
            <a href="DriverDashboardOpen" class="dashboard-link">Go to Dashboard</a>
        </div>
    </div>
</body>
</html>