<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Digi Transport - Add New Trip</title>
</head>
<body style="margin: 0; padding: 0; font-family: 'Poppins', sans-serif; background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); min-height: 100vh; display: flex; justify-content: center; align-items: center; position: relative; overflow: hidden;">

    <!-- Background transportation elements -->
    <img src="https://cdn-icons-png.flaticon.com/512/854/854878.png" alt="Route" style="position: absolute; width: 200px; bottom: 5%; left: 5%; opacity: 0.08; transform: rotate(-5deg); z-index: 0;">
    <img src="https://cdn-icons-png.flaticon.com/512/2832/2832737.png" alt="Calendar" style="position: absolute; width: 150px; top: 15%; right: 8%; opacity: 0.08; transform: rotate(10deg); z-index: 0;">

    <div style="width: 450px; background: white; padding: 40px; border-radius: 15px; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1); position: relative; z-index: 1;">
        <div style="text-align: center; margin-bottom: 30px;">
            <img src="https://cdn-icons-png.flaticon.com/512/2451/2451983.png" alt="Trip" style="width: 60px; height: 60px; margin-bottom: 15px;">
            <h2 style="margin: 0; color: #2c3e50; font-size: 1.8rem;">Schedule New Trip</h2>
            <p style="margin-top: 5px; color: #7f8c8d; font-size: 0.9rem;">Plan your journey with precise details</p>
        </div>

        <form action="AddTrip" method="post" style="display: flex; flex-direction: column; gap: 15px;">
            <div style="display: flex; flex-direction: column;">
                <label style="margin-bottom: 5px; font-size: 0.9rem; color: #34495e; font-weight: 500;">Trip Date</label>
                <input type="date" name="date" placeholder="Enter date of trip" required 
                    style="padding: 12px 15px; border: 1px solid #ddd; border-radius: 8px; font-size: 0.95rem; transition: all 0.3s ease;"
                    onfocus="this.style.borderColor='#3498db'; this.style.boxShadow='0 0 0 3px rgba(52, 152, 219, 0.2)'" 
                    onblur="this.style.borderColor='#ddd'; this.style.boxShadow='none'">
            </div>

            <div style="display: flex; flex-direction: column;">
                <label style="margin-bottom: 5px; font-size: 0.9rem; color: #34495e; font-weight: 500;">Start Location</label>
                <input type="text" name="StartLocation" placeholder="Trip start from" required 
                    style="padding: 12px 15px; border: 1px solid #ddd; border-radius: 8px; font-size: 0.95rem; transition: all 0.3s ease;"
                    onfocus="this.style.borderColor='#3498db'; this.style.boxShadow='0 0 0 3px rgba(52, 152, 219, 0.2)'" 
                    onblur="this.style.borderColor='#ddd'; this.style.boxShadow='none'">
            </div>

            <div style="display: flex; flex-direction: column;">
                <label style="margin-bottom: 5px; font-size: 0.9rem; color: #34495e; font-weight: 500;">End Location</label>
                <input type="text" name="EndLocation" placeholder="Trip End Location" required 
                    style="padding: 12px 15px; border: 1px solid #ddd; border-radius: 8px; font-size: 0.95rem; transition: all 0.3s ease;"
                    onfocus="this.style.borderColor='#3498db'; this.style.boxShadow='0 0 0 3px rgba(52, 152, 219, 0.2)'" 
                    onblur="this.style.borderColor='#ddd'; this.style.boxShadow='none'">
            </div>

            <div style="display: flex; gap: 15px;">
                <div style="flex: 1; display: flex; flex-direction: column;">
                    <label style="margin-bottom: 5px; font-size: 0.9rem; color: #34495e; font-weight: 500;">Departure Time</label>
                    <input type="time" name="departureTime" placeholder="Departure Time" required 
                        style="padding: 12px 15px; border: 1px solid #ddd; border-radius: 8px; font-size: 0.95rem; transition: all 0.3s ease;"
                        onfocus="this.style.borderColor='#3498db'; this.style.boxShadow='0 0 0 3px rgba(52, 152, 219, 0.2)'" 
                        onblur="this.style.borderColor='#ddd'; this.style.boxShadow='none'">
                </div>
                <div style="flex: 1; display: flex; flex-direction: column;">
                    <label style="margin-bottom: 5px; font-size: 0.9rem; color: #34495e; font-weight: 500;">Arrival Time</label>
                    <input type="time" name="arrivalTime" placeholder="Arrival time" required 
                        style="padding: 12px 15px; border: 1px solid #ddd; border-radius: 8px; font-size: 0.95rem; transition: all 0.3s ease;"
                        onfocus="this.style.borderColor='#3498db'; this.style.boxShadow='0 0 0 3px rgba(52, 152, 219, 0.2)'" 
                        onblur="this.style.borderColor='#ddd'; this.style.boxShadow='none'">
                </div>
            </div>

            <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 20px;">
                <a href="DriverDashboardOpen" style="text-decoration: none; color: #7f8c8d; font-size: 0.9rem; display: flex; align-items: center;">
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" viewBox="0 0 16 16" style="margin-right: 5px;">
                        <path fill-rule="evenodd" d="M15 8a.5.5 0 0 0-.5-.5H2.707l3.147-3.146a.5.5 0 1 0-.708-.708l-4 4a.5.5 0 0 0 0 .708l4 4a.5.5 0 0 0 .708-.708L2.707 8.5H14.5A.5.5 0 0 0 15 8z"/>
                    </svg>
                    Back to Dashboard
                </a>
                <input type="submit" value="Schedule Trip" 
                    style="background: linear-gradient(135deg, #2ecc71, #27ae60); color: white; border: none; padding: 12px 25px; border-radius: 8px; font-size: 0.95rem; cursor: pointer; transition: all 0.3s ease;"
                    onmouseover="this.style.transform='translateY(-2px)'; this.style.boxShadow='0 5px 15px rgba(46, 204, 113, 0.4)'"
                    onmouseout="this.style.transform='none'; this.style.boxShadow='none'">
            </div>
        </form>

        <p style="color: #e74c3c; font-size: 0.9rem; text-align: center; margin-top: 20px; height: 20px;">
            <%= request.getAttribute("error") != null ? request.getAttribute("error") : "" %>
        </p>
    </div>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        /* Time input customization */
        input[type="time"]::-webkit-calendar-picker-indicator {
            background: none;
            display: none;
        }
        
        /* Date input customization */
        input[type="date"]::-webkit-calendar-picker-indicator {
            background: none;
            display: none;
        }
        
        /* Reusable styles from previous forms */
        .digi-form-container {
            width: 450px;
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            position: relative;
            z-index: 1;
        }
        
        .digi-form-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .digi-form-input {
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 0.95rem;
            transition: all 0.3s ease;
        }
    </style>
</body>
</html>