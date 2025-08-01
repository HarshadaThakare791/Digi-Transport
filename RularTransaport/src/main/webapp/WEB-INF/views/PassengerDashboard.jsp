<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
    <title>Digi Transport - Passenger Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        /* Base Styles */
        body {
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
            overflow: hidden;
        }

        /* Background Elements */
        .bg-icon {
            position: absolute;
            width: 180px;
            opacity: 0.08;
            z-index: 0;
        }
        
        .bg-bus {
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

        /* Main Container */
        .dashboard-container {
            width: 600px;
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            position: relative;
            z-index: 1;
        }

        /* Header Section */
        .dashboard-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .dashboard-icon {
            width: 70px;
            height: 70px;
            margin-bottom: 15px;
        }
        
        .dashboard-title {
            margin: 0;
            color: #2c3e50;
            font-size: 2rem;
        }
        
        .dashboard-subtitle {
            margin-top: 10px;
            color: #7f8c8d;
            font-size: 1rem;
        }

        /* Menu Grid */
        .menu-grid {
            display: grid;
            grid-template-columns: 1fr;
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .menu-card {
            text-decoration: none;
            color: #2c3e50;
            padding: 25px;
            border-radius: 10px;
            transition: all 0.3s ease;
            text-align: center;
            border: 1px solid rgba(0, 0, 0, 0.1);
        }
        
        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
        
        .card-icon {
            width: 40px;
            height: 40px;
            margin-bottom: 10px;
        }
        
        .card-title {
            margin: 0;
            font-size: 1.1rem;
        }
        
        .card-description {
            margin: 5px 0 0;
            font-size: 0.85rem;
            color: #7f8c8d;
        }

        /* Color Variations */
        .card-blue {
            background: rgba(52, 152, 219, 0.1);
            border-color: rgba(52, 152, 219, 0.2);
        }
        
        .card-green {
            background: rgba(46, 204, 113, 0.1);
            border-color: rgba(46, 204, 113, 0.2);
        }
        
        .card-red {
            background: rgba(231, 76, 60, 0.1);
            border-color: rgba(231, 76, 60, 0.2);
        }

        /* Footer */
        .dashboard-footer {
            text-align: center;
            margin-top: 20px;
            font-size: 0.9rem;
            color: #7f8c8d;
        }
    </style>
</head>
<body>
    <!-- Background transportation elements -->
    <img src="https://cdn-icons-png.flaticon.com/512/2784/2784487.png" alt="Bus" class="bg-icon bg-bus">
    <img src="https://cdn-icons-png.flaticon.com/512/2202/2202112.png" alt="Passenger" class="bg-icon bg-passenger">

    <div class="dashboard-container">
        <div class="dashboard-header">
            <img src="https://cdn-icons-png.flaticon.com/512/2202/2202112.png" alt="Passenger" class="dashboard-icon">
            <h1 class="dashboard-title">Passenger Dashboard</h1>
            <p class="dashboard-subtitle">Manage your travel plans</p>
        </div>

        <div class="menu-grid">
            <a href="SearchTripOpen" class="menu-card card-blue">
                <img src="https://cdn-icons-png.flaticon.com/512/2907/2907256.png" alt="Search Trips" class="card-icon">
                <h3 class="card-title">Search for Trips</h3>
                <p class="card-description">Find available transportation</p>
            </a>
            
            <a href="ViewMyBooking" class="menu-card card-green">
                <img src="https://cdn-icons-png.flaticon.com/512/3448/3448409.png" alt="View Bookings" class="card-icon">
                <h3 class="card-title">View My Bookings</h3>
                <p class="card-description">Manage your reservations</p>
            </a>
            
            <a href="PassengerLoginOpen" class="menu-card card-red">
                <img src="https://cdn-icons-png.flaticon.com/512/1828/1828427.png" alt="Logout" class="card-icon">
                <h3 class="card-title">Back to Login</h3>
                <p class="card-description">Return to login screen</p>
            </a>
        </div>

        <div class="dashboard-footer">
            <p>Digi Transport Passenger Panel v1.0</p>
        </div>
    </div>
</body>
</html>