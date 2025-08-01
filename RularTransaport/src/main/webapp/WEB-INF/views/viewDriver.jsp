<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.List" %>
<%@ page import="com.Dao.DriverDao" %> 
<%@ page import="com.harshada.model.Driver" %> 
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Driver Management - Digi Transport</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #3498db;
            --secondary-color: #2980b9;
            --danger-color: #e74c3c;
            --warning-color: #f39c12;
            --success-color: #2ecc71;
            --dark-color: #2c3e50;
            --medium-color: #34495e;
            --light-color: #7f8c8d;
            --bg-light: #f5f7fa;
            --border-color: #ddd;
            --shadow-sm: 0 1px 3px rgba(0,0,0,0.1);
            --shadow-md: 0 4px 6px rgba(0,0,0,0.1);
            --shadow-lg: 0 10px 25px rgba(0,0,0,0.1);
            --transition: all 0.3s ease;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            color: var(--dark-color);
            line-height: 1.6;
            position: relative;
            overflow-x: hidden;
        }

        /* Background elements */
        .bg-icon {
            position: absolute;
            width: 150px;
            opacity: 0.1;
            z-index: 0;
            pointer-events: none;
        }
        
        .bg-bus {
            bottom: 10%;
            left: 5%;
            transform: rotate(-15deg);
            animation: float 6s ease-in-out infinite;
        }
        
        .bg-driver {
            top: 15%;
            right: 5%;
            transform: rotate(15deg);
            animation: float 8s ease-in-out infinite 1s;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0) rotate(-15deg); }
            50% { transform: translateY(-20px) rotate(-15deg); }
        }

        /* Main container */
        .container {
            width: 95%;
            max-width: 1200px;
            margin: 2rem auto;
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: var(--shadow-lg);
            position: relative;
            z-index: 1;
        }

        /* Header */
        .page-header {
            color: var(--dark-color);
            text-align: center;
            margin-bottom: 2rem;
            font-size: 2rem;
            position: relative;
            padding-bottom: 1rem;
            font-weight: 600;
        }

        .page-header:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 4px;
            background: var(--primary-color);
            border-radius: 2px;
        }

        /* Table styling */
        .data-table-wrapper {
            overflow-x: auto;
            margin: 2rem 0;
            border-radius: 8px;
            box-shadow: var(--shadow-md);
        }

        .data-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }

        .data-table th, 
        .data-table td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid var(--border-color);
        }

        .data-table th {
            background: var(--primary-color);
            color: white;
            font-weight: 500;
            position: sticky;
            top: 0;
        }

        .data-table tr:nth-child(even) {
            background-color: var(--bg-light);
        }

        .data-table tr:hover {
            background-color: rgba(52, 152, 219, 0.05);
        }

        /* Action buttons */
        .action-btn {
            display: inline-flex;
            align-items: center;
            padding: 8px 16px;
            border-radius: 4px;
            font-weight: 500;
            text-decoration: none;
            transition: var(--transition);
            font-size: 14px;
            border: 1px solid var(--border-color);
            cursor: pointer;
            background-color: white;
            color: var(--dark-color);
        }
        
        .delete-btn {
            color: var(--danger-color);
            border-color: var(--danger-color);
        }
        
        .delete-btn:hover {
            background-color: var(--danger-color);
            color: white;
        }

        /* Navigation */
        .nav-link {
            display: inline-flex;
            align-items: center;
            margin-top: 1.5rem;
            padding: 10px 20px;
            color: var(--dark-color);
            text-decoration: none;
            border-radius: 4px;
            transition: var(--transition);
            font-weight: 500;
            background-color: white;
            border: 1px solid var(--border-color);
            box-shadow: var(--shadow-sm);
        }

        .nav-link:hover {
            background-color: var(--bg-light);
            text-decoration: none;
        }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 2rem;
        }

        .empty-state-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
            color: var(--light-color);
        }

        .empty-state h3 {
            color: var(--medium-color);
            margin-bottom: 0.5rem;
        }

        .empty-state p {
            color: var(--light-color);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                width: 98%;
                padding: 1rem;
            }
            
            .page-header {
                font-size: 1.5rem;
            }
            
            .data-table th, 
            .data-table td {
                padding: 0.75rem;
                font-size: 0.9rem;
            }
            
            .bg-bus, .bg-driver {
                display: none;
            }
        }
    </style>
</head>
<body>
    <!-- Background transportation elements -->
    <img src="https://cdn-icons-png.flaticon.com/512/2784/2784487.png" alt="Bus" class="bg-icon bg-bus">
    <img src="https://cdn-icons-png.flaticon.com/512/3069/3069172.png" alt="Driver" class="bg-icon bg-driver">

    <div class="container">
        <h1 class="page-header">Driver Management</h1>
        
        <div class="data-table-wrapper">
            <table class="data-table">
                <thead>
                    <tr>
                        <th>Driver Name</th>
                        <th>Contact</th>
                        <th>Vehicle</th>
                        <th>Email</th>
                        <th>Password</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<Driver> driverList = (List<Driver>) request.getAttribute("driver");
                        if (driverList != null && !driverList.isEmpty()) {
                            for (Driver d : driverList) {
                    %>
                    <tr>
                        <td><%= d.getDname() %></td>
                        <td><%= d.getDcontact() %></td>
                        <td><%= d.getVehicle() %></td>
                        <td><%= d.getDemail() %></td>
                        <td><%= d.getDpassword() %></td>
                        <td>
                            <button class="action-btn delete-btn" 
                                    onclick="confirmDelete('<%= d.getDcontact() %>', '<%= d.getDname() %>')">
                                Delete
                            </button>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="6">
                            <div class="empty-state">
                                <div class="empty-state-icon">🚕</div>
                                <h3>No Drivers Found</h3>
                                <p>There are currently no drivers registered in the system.</p>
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

    <script>
        function confirmDelete(dcontact, dname) {
            if (confirm(`Are you sure you want to delete driver ${dname} (${dcontact})?`)) {
                window.location.href = 'DeleteDriver?Dcontact=' + dcontact;
            }
        }
    </script>
</body>
</html>