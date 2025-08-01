<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.List" %>
<%@ page import="com.harshada.model.Passenger" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <title>Passenger Management - Digi Transport</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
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
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            position: relative;
            overflow-x: hidden;
            color: var(--text-color);
        }
        
        .bg-icon {
            position: absolute;
            opacity: 0.08;
            z-index: 0;
        }
        
        .bg-bus {
            width: 180px;
            bottom: 10%;
            left: 10%;
            transform: rotate(-15deg);
        }
        
        .bg-passenger {
            width: 150px;
            top: 20%;
            right: 10%;
            transform: rotate(15deg);
        }
        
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
        
        .page-header {
            color: var(--dark-color);
            text-align: center;
            margin-bottom: 30px;
            font-size: 2rem;
            position: relative;
            padding-bottom: 15px;
        }
        
        .page-header:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 3px;
            background: var(--primary-color);
            border-radius: 3px;
        }
        
        .data-table-wrapper {
            overflow-x: auto;
            margin-bottom: 30px;
        }
        
        .data-table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        
        .data-table th {
            background: var(--primary-color);
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: 500;
        }
        
        .data-table td {
            padding: 15px;
            border-bottom: 1px solid var(--border-color);
        }
        
        .data-table tr:hover {
            background-color: rgba(52, 152, 219, 0.05);
        }
        
        .empty-state {
            text-align: center;
            padding: 40px 20px;
        }
        
        .empty-state-icon {
            font-size: 3rem;
            margin-bottom: 15px;
        }
        
        .empty-state h3 {
            color: var(--dark-color);
            margin-bottom: 10px;
        }
        
        .empty-state p {
            color: var(--text-color);
            opacity: 0.8;
        }
        
        .nav-link {
            display: inline-block;
            padding: 10px 20px;
            background: var(--primary-color);
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: all 0.3s ease;
            margin-top: 20px;
        }
        
        .nav-link:hover {
            background: var(--secondary-color);
            transform: translateY(-2px);
            box-shadow: var(--shadow);
        }
    </style>
</head>
<body>
    <!-- Background icons -->
    <img src="https://cdn-icons-png.flaticon.com/512/2784/2784487.png" alt="Bus" class="bg-icon bg-bus">
    <img src="https://cdn-icons-png.flaticon.com/512/2202/2202112.png" alt="Passenger" class="bg-icon bg-passenger">

    <div class="container">
        <h1 class="page-header">Passenger Management</h1>

        <div class="data-table-wrapper">
            <table class="data-table">
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Contact</th>
                        <th>Address</th>
                        <th>Email</th>
                        <th>Password</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<Passenger> plist = (List<Passenger>) request.getAttribute("passengers");
                        if (plist != null && !plist.isEmpty()) {
                            for (Passenger p : plist) {
                    %>
                    <tr>
                        <td><%= p.getPname() %></td>
                        <td><%= p.getPcontact() %></td>
                        <td><%= p.getPaddress() %></td>
                        <td><%= p.getPemail() %></td>
                        <td><%= p.getPassword() %></td> <!-- Changed to show actual password -->
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="5">
                            <div class="empty-state">
                                <div class="empty-state-icon">👤</div>
                                <h3>No Passengers Found</h3>
                                <p>There are currently no passengers enrolled in the system.</p>
                            </div>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>

        <div style="text-align: center;">
            <a href="AdminDashboardOpen" class="nav-link">Back to Dashboard</a>
        </div>
    </div>
</body>
</html>