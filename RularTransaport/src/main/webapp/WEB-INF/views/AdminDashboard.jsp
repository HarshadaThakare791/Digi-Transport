<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Digi Transport - Admin Dashboard</title>
</head>
<body style="margin: 0; padding: 0; font-family: 'Poppins', sans-serif; background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); min-height: 100vh; display: flex; justify-content: center; align-items: center; position: relative; overflow: hidden;">

    <!-- Background transportation elements -->
    <img src="https://cdn-icons-png.flaticon.com/512/2784/2784487.png" alt="Bus" style="position: absolute; width: 180px; bottom: 5%; left: 5%; opacity: 0.08; transform: rotate(-15deg); z-index: 0;">
    <img src="https://cdn-icons-png.flaticon.com/512/3069/3069172.png" alt="Driver" style="position: absolute; width: 150px; top: 15%; right: 8%; opacity: 0.08; transform: rotate(15deg); z-index: 0;">

    <div style="width: 600px; background: white; padding: 40px; border-radius: 15px; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1); position: relative; z-index: 1;">
        <div style="text-align: center; margin-bottom: 30px;">
            <img src="https://cdn-icons-png.flaticon.com/512/3281/3281289.png" alt="Admin" style="width: 70px; height: 70px; margin-bottom: 15px;">
            <h1 style="margin: 0; color: #2c3e50; font-size: 2rem;">Admin Dashboard</h1>
            <p style="margin-top: 10px; color: #7f8c8d; font-size: 1rem;">Manage your transportation network</p>
        </div>

        <div style="display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; margin-bottom: 30px;">
            <a href="AddDriverForm" style="text-decoration: none; color: #2c3e50; background: rgba(52, 152, 219, 0.1); padding: 25px; border-radius: 10px; transition: all 0.3s ease; text-align: center; border: 1px solid rgba(52, 152, 219, 0.2);">
                <img src="https://cdn-icons-png.flaticon.com/512/3069/3069172.png" alt="Add Driver" style="width: 40px; height: 40px; margin-bottom: 10px;">
                <h3 style="margin: 0; font-size: 1.1rem;">Add Driver</h3>
                <p style="margin: 5px 0 0; font-size: 0.85rem; color: #7f8c8d;">Register new drivers</p>
            </a>
            
            <a href="viewDriver" style="text-decoration: none; color: #2c3e50; background: rgba(46, 204, 113, 0.1); padding: 25px; border-radius: 10px; transition: all 0.3s ease; text-align: center; border: 1px solid rgba(46, 204, 113, 0.2);">
                <img src="https://cdn-icons-png.flaticon.com/512/3448/3448409.png" alt="View Drivers" style="width: 40px; height: 40px; margin-bottom: 10px;">
                <h3 style="margin: 0; font-size: 1.1rem;">View Drivers</h3>
                <p style="margin: 5px 0 0; font-size: 0.85rem; color: #7f8c8d;">Manage driver accounts</p>
            </a>
            
            <a href="viewPassenger" style="text-decoration: none; color: #2c3e50; background: rgba(155, 89, 182, 0.1); padding: 25px; border-radius: 10px; transition: all 0.3s ease; text-align: center; border: 1px solid rgba(155, 89, 182, 0.2);">
                <img src="https://cdn-icons-png.flaticon.com/512/2202/2202112.png" alt="View Passengers" style="width: 40px; height: 40px; margin-bottom: 10px;">
                <h3 style="margin: 0; font-size: 1.1rem;">View Passengers</h3>
                <p style="margin: 5px 0 0; font-size: 0.85rem; color: #7f8c8d;">Manage passenger accounts</p>
            </a>
            
            <a href="AdminLoginOpen" style="text-decoration: none; color: #2c3e50; background: rgba(231, 76, 60, 0.1); padding: 25px; border-radius: 10px; transition: all 0.3s ease; text-align: center; border: 1px solid rgba(231, 76, 60, 0.2);">
                <img src="https://cdn-icons-png.flaticon.com/512/1828/1828427.png" alt="Logout" style="width: 40px; height: 40px; margin-bottom: 10px;">
                <h3 style="margin: 0; font-size: 1.1rem;">Back to Login</h3>
                <p style="margin: 5px 0 0; font-size: 0.85rem; color: #7f8c8d;">Return to login screen</p>
            </a>
        </div>

        <div style="text-align: center; margin-top: 20px; font-size: 0.9rem; color: #7f8c8d;">
            <p>Digi Transport Admin Panel v1.0</p>
        </div>
    </div>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        a:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
        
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
        
        .digi-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
    </style>
</body>
</html>