<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Digi Transport - Smart Journey Solutions</title>
</head>
<body style="margin: 0; padding: 0; font-family: 'Poppins', sans-serif; background: linear-gradient(135deg, #1a2980, #26d0ce); min-height: 100vh; display: flex; flex-direction: column; justify-content: center; align-items: center; color: white; position: relative; overflow: hidden;">

    <!-- Background transportation elements -->
    <img src="https://cdn-icons-png.flaticon.com/512/2784/2784487.png" alt="Bus" style="position: absolute; width: 150px; top: 10%; left: 5%; opacity: 0.1; transform: rotate(-15deg);">
    <img src="https://cdn-icons-png.flaticon.com/512/3235/3235077.png" alt="Taxi" style="position: absolute; width: 120px; bottom: 15%; right: 8%; opacity: 0.1; transform: rotate(10deg);">
    <img src="https://cdn-icons-png.flaticon.com/512/2933/2933245.png" alt="Route" style="position: absolute; width: 100px; top: 25%; right: 10%; opacity: 0.1;">

    <div style="text-align: center; max-width: 900px; padding: 50px; background-color: rgba(255, 255, 255, 0.1); backdrop-filter: blur(12px); border-radius: 25px; box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3); z-index: 10; border: 1px solid rgba(255, 255, 255, 0.2);">
        <div style="display: flex; justify-content: center; margin-bottom: 20px;">
            <img src="https://cdn-icons-png.flaticon.com/512/2452/2452499.png" alt="Digi Transport Logo" style="width: 80px; height: 80px; margin-right: 20px;">
            <div>
                <h1 style="font-size: 3.2rem; margin: 0; font-weight: 700; letter-spacing: 1px; background: linear-gradient(to right, #ffffff, #e0e0e0); -webkit-background-clip: text; -webkit-text-fill-color: transparent;">Digi Transport</h1>
                <p style="font-size: 1.2rem; margin-top: 5px; opacity: 0.9;">Smart Solutions for Modern Commuters</p>
            </div>
        </div>

        <div style="display: flex; justify-content: space-around; margin: 50px 0; flex-wrap: wrap;">
            <div style="width: 250px; margin: 15px; perspective: 1000px;">
                <div style="background: rgba(255, 255, 255, 0.15); border-radius: 15px; padding: 25px; transition: all 0.5s ease; transform-style: preserve-3d; height: 100%;">
                    <img src="https://cdn-icons-png.flaticon.com/512/2202/2202112.png" alt="Passenger" style="width: 80px; height: 80px; margin-bottom: 15px;">
                    <h3 style="margin: 15px 0; font-weight: 500;">Passenger</h3>
                    <p style="font-size: 0.9rem; opacity: 0.8; margin-bottom: 20px;">Book rides easily, track your driver, and enjoy safe journeys</p>
                    <a href="PassengerLoginOpen" style="text-decoration: none; color: white; background: rgba(255, 255, 255, 0.2); padding: 10px 25px; border-radius: 30px; font-size: 1rem; transition: all 0.3s ease; display: inline-block; border: 1px solid rgba(255, 255, 255, 0.3);">Login</a>
                </div>
            </div>

            <div style="width: 250px; margin: 15px; perspective: 1000px;">
                <div style="background: rgba(255, 255, 255, 0.15); border-radius: 15px; padding: 25px; transition: all 0.5s ease; transform-style: preserve-3d; height: 100%;">
                    <img src="https://cdn-icons-png.flaticon.com/512/3069/3069172.png" alt="Driver" style="width: 80px; height: 80px; margin-bottom: 15px;">
                    <h3 style="margin: 15px 0; font-weight: 500;">Driver</h3>
                    <p style="font-size: 0.9rem; opacity: 0.8; margin-bottom: 20px;">Manage trips, accept bookings, and grow your business</p>
                    <a href="DriverLoginOpen" style="text-decoration: none; color: white; background: rgba(255, 255, 255, 0.2); padding: 10px 25px; border-radius: 30px; font-size: 1rem; transition: all 0.3s ease; display: inline-block; border: 1px solid rgba(255, 255, 255, 0.3);">Login</a>
                </div>
            </div>

            <div style="width: 250px; margin: 15px; perspective: 1000px;">
                <div style="background: rgba(255, 255, 255, 0.15); border-radius: 15px; padding: 25px; transition: all 0.5s ease; transform-style: preserve-3d; height: 100%;">
                    <img src="https://cdn-icons-png.flaticon.com/512/3281/3281289.png" alt="Admin" style="width: 80px; height: 80px; margin-bottom: 15px;">
                    <h3 style="margin: 15px 0; font-weight: 500;">Admin</h3>
                    <p style="font-size: 0.9rem; opacity: 0.8; margin-bottom: 20px;">Monitor system, manage users, and ensure smooth operations</p>
                    <a href="AdminLoginOpen" style="text-decoration: none; color: white; background: rgba(255, 255, 255, 0.2); padding: 10px 25px; border-radius: 30px; font-size: 1rem; transition: all 0.3s ease; display: inline-block; border: 1px solid rgba(255, 255, 255, 0.3);">Login</a>
                </div>
            </div>
        </div>

        <div style="margin-top: 30px; font-size: 0.9rem; opacity: 0.8;">
            <p>Join thousands of satisfied users in our transportation network</p>
            <div style="display: flex; justify-content: center; margin-top: 15px;">
                <div style="margin: 0 15px;">
                    <span style="font-size: 1.5rem; font-weight: 700;">10K+</span>
                    <p style="margin: 5px 0;">Daily Rides</p>
                </div>
                <div style="margin: 0 15px;">
                    <span style="font-size: 1.5rem; font-weight: 700;">500+</span>
                    <p style="margin: 5px 0;">Verified Drivers</p>
                </div>
                <div style="margin: 0 15px;">
                    <span style="font-size: 1.5rem; font-weight: 700;">99%</span>
                    <p style="margin: 5px 0;">Satisfaction</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Fonts and Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <style>
        a:hover {
            background: rgba(255, 255, 255, 0.3) !important;
            transform: translateY(-3px);
            box-shadow: 0 8px 15px rgba(0, 0, 0, 0.2);
        }
        
        div[style*="perspective"]:hover div {
            transform: rotateY(10deg);
        }
        
        img[alt*="Logo"] {
            animation: float 3s ease-in-out infinite;
        }
        
        @keyframes float {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
            100% { transform: translateY(0px); }
        }
    </style>
</body>
</html>