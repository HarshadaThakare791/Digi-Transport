<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Digi Transport - Passenger Login</title>
</head>
<body style="margin: 0; padding: 0; font-family: 'Poppins', sans-serif; background: linear-gradient(135deg, #1a2980, #26d0ce); min-height: 100vh; display: flex; justify-content: center; align-items: center; position: relative; overflow: hidden;">

    <!-- Background transportation elements -->
    <img src="https://cdn-icons-png.flaticon.com/512/2202/2202112.png" alt="Passenger" style="position: absolute; width: 180px; bottom: 10%; left: 10%; opacity: 0.08; transform: rotate(-15deg); z-index: 0;">
    <img src="https://cdn-icons-png.flaticon.com/512/2889/2889676.png" alt="Security" style="position: absolute; width: 150px; top: 20%; right: 10%; opacity: 0.08; transform: rotate(15deg); z-index: 0;">

    <div style="width: 400px; background: rgba(255, 255, 255, 0.1); backdrop-filter: blur(10px); padding: 40px; border-radius: 15px; box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2); position: relative; z-index: 1; border: 1px solid rgba(255, 255, 255, 0.2);">
        <div style="text-align: center; margin-bottom: 30px;">
            <img src="https://cdn-icons-png.flaticon.com/512/2202/2202112.png" alt="Passenger" style="width: 70px; height: 70px; margin-bottom: 15px; filter: drop-shadow(0 5px 5px rgba(0,0,0,0.2));">
            <h1 style="margin: 0; color: white; font-size: 2rem; font-weight: 600;">Passenger Login</h1>
            <p style="margin-top: 10px; color: rgba(255,255,255,0.8); font-size: 0.95rem;">Sign in to book your journey</p>
        </div>

        <form action="PassengerLogin" method="post" style="display: flex; flex-direction: column; gap: 20px;">
            <div style="display: flex; flex-direction: column;">
                <label style="margin-bottom: 8px; font-size: 0.9rem; color: rgba(255,255,255,0.9);">Mobile Number</label>
                <input type="text" name="Pcontact" placeholder="Enter registered mobile number" required 
                    style="padding: 14px 15px; border: none; border-radius: 8px; font-size: 0.95rem; background: rgba(255,255,255,0.9); transition: all 0.3s ease;"
                    onfocus="this.style.boxShadow='0 0 0 3px rgba(255,255,255,0.3)'" 
                    onblur="this.style.boxShadow='none'">
            </div>

            <div style="display: flex; flex-direction: column;">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 8px;">
                    <label style="font-size: 0.9rem; color: rgba(255,255,255,0.9);">Password</label>
                    <a href="PassengerPassOpen" style="font-size: 0.8rem; color: rgba(255,255,255,0.7); text-decoration: none;">Forgot Password?</a>
                </div>
                <input type="password" name="password" placeholder="Enter your password" required 
                    style="padding: 14px 15px; border: none; border-radius: 8px; font-size: 0.95rem; background: rgba(255,255,255,0.9); transition: all 0.3s ease;"
                    onfocus="this.style.boxShadow='0 0 0 3px rgba(255,255,255,0.3)'" 
                    onblur="this.style.boxShadow='none'">
            </div>

            <input type="submit" value="Login" 
                style="background: linear-gradient(to right, #ffffff, #e0e0e0); color: #1a2980; border: none; padding: 14px; border-radius: 8px; font-size: 1rem; font-weight: 600; cursor: pointer; transition: all 0.3s ease; margin-top: 10px;"
                onmouseover="this.style.transform='translateY(-2px)'; this.style.boxShadow='0 5px 15px rgba(0,0,0,0.2)'"
                onmouseout="this.style.transform='none'; this.style.boxShadow='none'">

            <div style="text-align: center; margin-top: 20px; color: rgba(255,255,255,0.8); font-size: 0.9rem;">
                Don't have an account? <a href="PassengerRegisterOpen" style="color: white; font-weight: 500; text-decoration: none;">Register here</a>
            </div>
        </form>

        <div style="text-align: center; margin-top: 30px;">
            <a href="index" style="color: rgba(255,255,255,0.8); font-size: 0.9rem; text-decoration: none; display: inline-flex; align-items: center;">
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" viewBox="0 0 16 16" style="margin-right: 5px;">
                    <path fill-rule="evenodd" d="M15 8a.5.5 0 0 0-.5-.5H2.707l3.147-3.146a.5.5 0 1 0-.708-.708l-4 4a.5.5 0 0 0 0 .708l4 4a.5.5 0 0 0 .708-.708L2.707 8.5H14.5A.5.5 0 0 0 15 8z"/>
                </svg>
                Return to Home
            </a>
        </div>
    </div>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        /* Reusable styles from previous pages */
        .digi-form-container {
            width: 400px;
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            position: relative;
            z-index: 1;
            border: 1px solid rgba(255,255,255,0.2);
        }
        
        .digi-form-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .digi-form-input {
            padding: 14px 15px;
            border: none;
            border-radius: 8px;
            font-size: 0.95rem;
            background: rgba(255,255,255,0.9);
            transition: all 0.3s ease;
        }
        
        a:hover {
            color: white !important;
            text-decoration: underline !important;
        }
    </style>
</body>
</html>