<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.harshada.model.Booking" %>
<%@ page import="com.harshada.model.Trip" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Driver Booking Requests</title>
<style>
    :root {
        --primary-color: #3498db;
        --secondary-color: #2980b9;
        --success-color: #2ecc71;
        --danger-color: #e74c3c;
        --light-color: #ecf0f1;
        --dark-color: #2c3e50;
        --text-color: #333;
        --border-color: #ddd;
        --shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    }
    
    body {
        font-family: 'Roboto', 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 0;
        background-color: #f8f9fa;
        color: var(--text-color);
        line-height: 1.6;
    }
    
    .container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 20px;
    }
    
    h2 {
        color: var(--dark-color);
        text-align: center;
        margin-bottom: 30px;
        padding-bottom: 15px;
        border-bottom: 2px solid var(--primary-color);
        font-weight: 600;
    }
    
    table {
        width: 100%;
        border-collapse: collapse;
        margin: 25px 0;
        box-shadow: var(--shadow);
        background-color: white;
        border-radius: 8px;
        overflow: hidden;
    }
    
    th, td {
        padding: 15px;
        text-align: left;
        border-bottom: 1px solid var(--border-color);
    }
    
    th {
        background-color: var(--primary-color);
        color: white;
        font-weight: 500;
        text-transform: uppercase;
        font-size: 0.9em;
        letter-spacing: 0.5px;
    }
    
    tr:nth-child(even) {
        background-color: var(--light-color);
    }
    
    tr:hover {
        background-color: #f1f1f1;
    }
    
    .action-btn {
        display: inline-block;
        padding: 8px 16px;
        border-radius: 4px;
        font-weight: 500;
        text-decoration: none;
        font-size: 0.9em;
        transition: all 0.3s ease;
        margin-right: 8px;
    }
    
    .btn-approve {
        background-color: var(--success-color);
        color: white;
        border: 1px solid var(--success-color);
    }
    
    .btn-approve:hover {
        background-color: #27ae60;
        transform: translateY(-1px);
    }
    
    .btn-reject {
        background-color: var(--danger-color);
        color: white;
        border: 1px solid var(--danger-color);
    }
    
    .btn-reject:hover {
        background-color: #c0392b;
        transform: translateY(-1px);
    }
    
    .no-bookings {
        text-align: center;
        padding: 30px;
        color: #7f8c8d;
        font-style: italic;
        font-size: 1.1em;
    }
    
    .status-pending {
        color: #f39c12;
        font-weight: 500;
    }
    
    .status-approved {
        color: var(--success-color);
        font-weight: 500;
    }
    
    .status-rejected {
        color: var(--danger-color);
        font-weight: 500;
    }
    
    @media (max-width: 768px) {
        table {
            display: block;
            overflow-x: auto;
        }
        
        th, td {
            padding: 12px 8px;
        }
        
        .action-btn {
            display: block;
            margin-bottom: 5px;
            text-align: center;
        }
    }
</style>
</head>
<body>
    <div class="container">
        <h2>Driver Booking Requests</h2>
        <table>
            <tr>
                <th>Booking ID</th>
                <th>Trip ID</th>
                <th>Passenger Contact</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
            <%
                List<Booking> bookings = (List<Booking>) request.getAttribute("bookingList");
                if (bookings != null && !bookings.isEmpty()) {
                    for (Booking b : bookings) {
                        String statusClass = "";
                        if ("Approved".equalsIgnoreCase(b.getStatus())) {
                            statusClass = "status-approved";
                        } else if ("Rejected".equalsIgnoreCase(b.getStatus())) {
                            statusClass = "status-rejected";
                        } else {
                            statusClass = "status-pending";
                        }
            %>
            <tr>
                <td><%= b.getBid() %></td>
                <td><%= b.getTid() %></td>
                <td><%= b.getPcontact() %></td>
                <td class="<%= statusClass %>"><%= b.getStatus() %></td>
                <td>
                    <a href="UpdateBookingStatus?Bid=<%=b.getBid()%>&status=Approved" class="action-btn btn-approve">Approve</a>
                    <a href="UpdateBookingStatus?Bid=<%=b.getBid()%>&status=Rejected" class="action-btn btn-reject">Reject</a>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="5" class="no-bookings">No booking requests found.</td>
            </tr>
            <%
                }
            %>
        </table>
         <a href="DriverDashboardOpen">Go to Dashboard</a>
    </div>
</body>
</html>