<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Digi Transport - Driver Dashboard</title>
</head>
<body style="margin: 0; padding: 0; font-family: 'Poppins', sans-serif; background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); min-height: 100vh; padding: 40px 20px; box-sizing: border-box; position: relative; overflow-x: hidden;">

    <!-- Background transportation elements -->
    <img src="https://cdn-icons-png.flaticon.com/512/3069/3069172.png" alt="Driver" style="position: absolute; width: 180px; bottom: 5%; left: 5%; opacity: 0.08; transform: rotate(-15deg); z-index: 0;">
    <img src="https://cdn-icons-png.flaticon.com/512/2451/2451983.png" alt="Trip" style="position: absolute; width: 150px; top: 15%; right: 8%; opacity: 0.08; transform: rotate(15deg); z-index: 0;">

    <div style="max-width: 1000px; margin: 0 auto; background: white; padding: 40px; border-radius: 15px; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1); position: relative; z-index: 1;">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
            <div>
                <h1 style="margin: 0; color: #2c3e50; font-size: 2rem; display: flex; align-items: center;">
                    <img src="https://cdn-icons-png.flaticon.com/512/3069/3069172.png" alt="Driver" style="width: 50px; height: 50px; margin-right: 15px;">
                    Driver Dashboard
                </h1>
                <p style="margin: 5px 0 0; color: #7f8c8d; font-size: 1rem;">Manage your trips and booking requests</p>
            </div>
            <a href="DriverLoginOpen" style="text-decoration: none; color: #7f8c8d; font-size: 0.9rem; display: flex; align-items: center; background: rgba(231, 76, 60, 0.1); padding: 8px 15px; border-radius: 30px; transition: all 0.3s ease;">
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" viewBox="0 0 16 16" style="margin-right: 5px;">
                    <path d="M7.5 1v7h1V1h-1z"/>
                    <path d="M3 8.812a4.999 4.999 0 0 1 2.578-4.375l-.485-.874A6 6 0 1 0 11 3.616l-.501.865A5 5 0 1 1 3 8.812z"/>
                </svg>
                Logout
            </a>
        </div>

        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px; margin-bottom: 30px;">
            <a href="AddTripForm" style="text-decoration: none; color: #2c3e50; background: rgba(52, 152, 219, 0.1); padding: 25px; border-radius: 10px; transition: all 0.3s ease; text-align: center; border: 1px solid rgba(52, 152, 219, 0.2);">
                <img src="https://cdn-icons-png.flaticon.com/512/2451/2451983.png" alt="Add Trip" style="width: 40px; height: 40px; margin-bottom: 10px;">
                <h3 style="margin: 0; font-size: 1.1rem;">Add Trip</h3>
                <p style="margin: 5px 0 0; font-size: 0.85rem; color: #7f8c8d;">Create new trip schedule</p>
            </a>
            
            <a href="viewTrip" style="text-decoration: none; color: #2c3e50; background: rgba(46, 204, 113, 0.1); padding: 25px; border-radius: 10px; transition: all 0.3s ease; text-align: center; border: 1px solid rgba(46, 204, 113, 0.2);">
                <img src="https://cdn-icons-png.flaticon.com/512/3448/3448409.png" alt="View Trips" style="width: 40px; height: 40px; margin-bottom: 10px;">
                <h3 style="margin: 0; font-size: 1.1rem;">View Trips</h3>
                <p style="margin: 5px 0 0; font-size: 0.85rem; color: #7f8c8d;">Manage your scheduled trips</p>
            </a>
            
            <a href="viewPassengerRequest" style="text-decoration: none; color: #2c3e50; background: rgba(155, 89, 182, 0.1); padding: 25px; border-radius: 10px; transition: all 0.3s ease; text-align: center; border: 1px solid rgba(155, 89, 182, 0.2);">
                <img src="https://cdn-icons-png.flaticon.com/512/3132/3132693.png" alt="Booking Requests" style="width: 40px; height: 40px; margin-bottom: 10px;">
                <h3 style="margin: 0; font-size: 1.1rem;">Booking Requests</h3>
                <p style="margin: 5px 0 0; font-size: 0.85rem; color: #7f8c8d;">View all booking requests</p>
            </a>
            
           
            
        </div>

        <div style="text-align: center; margin-top: 20px; font-size: 0.9rem; color: #7f8c8d; border-top: 1px solid #eee; padding-top: 20px;">
            <p>Digi Transport Driver Panel v1.0</p>
        </div>
    </div>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        a:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
        
        /* Color coding for status */
        .pending-card { background: rgba(241, 196, 15, 0.1); border-color: rgba(241, 196, 15, 0.2); }
        .approved-card { background: rgba(46, 204, 113, 0.1); border-color: rgba(46, 204, 113, 0.2); }
        .rejected-card { background: rgba(231, 76, 60, 0.1); border-color: rgba(231, 76, 60, 0.2); }
        
        /* Reusable styles from previous pages */
        .digi-card {
            text-decoration: none;
            color: #2c3e50;
            background: rgba(255, 255, 255, 0.7);
            padding: 25px;
            border-radius: 10px;
            transition: all 0.3s ease;
            text-align: center;
            border: 1px solid rgba(0, 0, 0, 0.1);
        }
    </style>
</body>
</html>