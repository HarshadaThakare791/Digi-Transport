<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Digi Transport - Passenger Registration</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #1a2980, #26d0ce);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        position: relative;
        overflow: hidden;
    }
    
    .form-container {
        width: 500px;
        max-height: 90vh;
        background: rgba(255, 255, 255, 0.1);
        backdrop-filter: blur(10px);
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
        position: relative;
        z-index: 1;
        border: 1px solid rgba(255, 255, 255, 0.2);
        overflow-y: auto;
    }
    
    .form-header {
        text-align: center;
        margin-bottom: 25px;
        position: sticky;
        top: 0;
        background: rgba(26, 41, 128, 0.7);
        backdrop-filter: blur(5px);
        padding: 15px 0;
        z-index: 2;
        border-radius: 10px 10px 0 0;
    }
    
    .form-content {
        padding: 0 10px;
    }
    
    .form-footer {
        position: sticky;
        bottom: 0;
        background: rgba(26, 41, 128, 0.7);
        backdrop-filter: blur(5px);
        padding: 15px 0;
        margin-top: 20px;
        border-radius: 0 0 10px 10px;
    }
    
    /* Rest of your existing styles... */
</style>
</head>
<body>
    <!-- Background transportation elements -->
    <img src="https://cdn-icons-png.flaticon.com/512/2202/2202112.png" alt="Passenger" style="position: absolute; width: 180px; bottom: 10%; left: 10%; opacity: 0.08; transform: rotate(-15deg); z-index: 0;">
    <img src="https://cdn-icons-png.flaticon.com/512/3132/3132693.png" alt="Register" style="position: absolute; width: 150px; top: 20%; right: 10%; opacity: 0.08; transform: rotate(15deg); z-index: 0;">

    <div class="form-container">
        <div class="form-header">
            <img src="https://cdn-icons-png.flaticon.com/512/3132/3132693.png" alt="Register" style="width: 60px; height: 60px; margin-bottom: 10px; filter: drop-shadow(0 5px 5px rgba(0,0,0,0.2));">
            <h2 style="margin: 0; color: white; font-size: 1.6rem; font-weight: 600; position: relative; padding-bottom: 10px;">
                Passenger Registration
                <span style="position: absolute; bottom: 0; left: 50%; transform: translateX(-50%); width: 60px; height: 2px; background: white; border-radius: 2px;"></span>
            </h2>
            <p style="margin-top: 8px; color: rgba(255,255,255,0.8); font-size: 0.9rem;">Create your account to start your journey</p>
        </div>

        <div class="form-content">
            <form action="PassengerRegister" method="post" style="display: flex; flex-direction: column; gap: 15px;">
                <!-- All your form fields here (same as before) -->
                <div style="display: flex; flex-direction: column;">
                    <label style="margin-bottom: 8px; font-size: 0.9rem; color: rgba(255,255,255,0.9);">Full Name</label>
                    <input type="text" name="Pname" placeholder="Enter your full name" required 
                        style="padding: 12px 15px; border: none; border-radius: 8px; font-size: 0.9rem; background: rgba(255,255,255,0.9); transition: all 0.3s ease;"
                        onfocus="this.style.boxShadow='0 0 0 3px rgba(255,255,255,0.3)'" 
                        onblur="this.style.boxShadow='none'">
                </div>

                <div style="display: flex; flex-direction: column;">
                    <label style="margin-bottom: 8px; font-size: 0.9rem; color: rgba(255,255,255,0.9);">Contact Number</label>
                    <input type="text" name="Pcontact" placeholder="Enter your contact number" required 
                        style="padding: 12px 15px; border: none; border-radius: 8px; font-size: 0.9rem; background: rgba(255,255,255,0.9); transition: all 0.3s ease;"
                        onfocus="this.style.boxShadow='0 0 0 3px rgba(255,255,255,0.3)'" 
                        onblur="this.style.boxShadow='none'">
                </div>

                <div style="display: flex; flex-direction: column;">
                    <label style="margin-bottom: 8px; font-size: 0.9rem; color: rgba(255,255,255,0.9);">Address</label>
                    <input type="text" name="Paddress" placeholder="Enter your address" required 
                        style="padding: 12px 15px; border: none; border-radius: 8px; font-size: 0.9rem; background: rgba(255,255,255,0.9); transition: all 0.3s ease;"
                        onfocus="this.style.boxShadow='0 0 0 3px rgba(255,255,255,0.3)'" 
                        onblur="this.style.boxShadow='none'">
                </div>

                <div style="display: flex; flex-direction: column;">
                    <label style="margin-bottom: 8px; font-size: 0.9rem; color: rgba(255,255,255,0.9);">Email</label>
                    <input type="email" name="Pemail" placeholder="Enter your email" required 
                        style="padding: 12px 15px; border: none; border-radius: 8px; font-size: 0.9rem; background: rgba(255,255,255,0.9); transition: all 0.3s ease;"
                        onfocus="this.style.boxShadow='0 0 0 3px rgba(255,255,255,0.3)'" 
                        onblur="this.style.boxShadow='none'">
                </div>

                <div style="display: flex; flex-direction: column;">
                    <label style="margin-bottom: 8px; font-size: 0.9rem; color: rgba(255,255,255,0.9);">Password</label>
                    <input type="password" name="password" placeholder="Create a password" required 
                        style="padding: 12px 15px; border: none; border-radius: 8px; font-size: 0.9rem; background: rgba(255,255,255,0.9); transition: all 0.3s ease;"
                        onfocus="this.style.boxShadow='0 0 0 3px rgba(255,255,255,0.3)'" 
                        onblur="this.style.boxShadow='none'">
                </div>

                <div class="form-footer">
                    <input type="submit" value="Register" 
                        style="background: linear-gradient(to right, #ffffff, #e0e0e0); color: #1a2980; border: none; padding: 12px; border-radius: 8px; font-size: 0.95rem; font-weight: 600; cursor: pointer; transition: all 0.3s ease; width: 100%;"
                        onmouseover="this.style.transform='translateY(-2px)'; this.style.boxShadow='0 5px 15px rgba(0,0,0,0.2)'"
                        onmouseout="this.style.transform='none'; this.style.boxShadow='none'">

                    <div style="text-align: center; margin-top: 15px; color: rgba(255,255,255,0.8); font-size: 0.85rem;">
                        Already have an account? <a href="PassengerLoginOpen" style="color: white; font-weight: 500; text-decoration: none;">Login here</a>
                    </div>
                </div>
            </form>
        </div>
    </div>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
</body>
</html>