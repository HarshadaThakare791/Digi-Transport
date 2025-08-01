<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Digi Transport - Delete Driver</title>
</head>
<body style="margin: 0; padding: 0; font-family: 'Poppins', sans-serif; background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); min-height: 100vh; display: flex; justify-content: center; align-items: center; position: relative; overflow: hidden;">

    <!-- Background transportation elements -->
    <img src="https://cdn-icons-png.flaticon.com/512/3069/3069172.png" alt="Driver" style="position: absolute; width: 180px; bottom: 5%; left: 5%; opacity: 0.08; transform: rotate(-15deg); z-index: 0;">
    <img src="https://cdn-icons-png.flaticon.com/512/3221/3221897.png" alt="Delete" style="position: absolute; width: 150px; top: 15%; right: 8%; opacity: 0.08; transform: rotate(15deg); z-index: 0;">

    <div style="width: 450px; background: white; padding: 40px; border-radius: 15px; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1); position: relative; z-index: 1;">
        <div style="text-align: center; margin-bottom: 30px;">
            <img src="https://cdn-icons-png.flaticon.com/512/3405/3405244.png" alt="Warning" style="width: 70px; height: 70px; margin-bottom: 15px;">
            <h2 style="margin: 0; color: #2c3e50; font-size: 1.8rem;">Delete Driver</h2>
            <p style="margin-top: 10px; color: #7f8c8d; font-size: 0.95rem;">Remove driver from the system</p>
        </div>

        <form action="DeleteDriver" method="post" style="display: flex; flex-direction: column; gap: 20px;">
            <div style="display: flex; flex-direction: column;">
                <label style="margin-bottom: 8px; font-size: 0.9rem; color: #34495e; font-weight: 500;">Driver Contact Number</label>
                <input type="text" name="dcontact" placeholder="Enter driver's contact number" required 
                    style="padding: 12px 15px; border: 1px solid #e74c3c; border-radius: 8px; font-size: 0.95rem; transition: all 0.3s ease;"
                    onfocus="this.style.borderColor='#e74c3c'; this.style.boxShadow='0 0 0 3px rgba(231, 76, 60, 0.2)'" 
                    onblur="this.style.borderColor='#e74c3c'; this.style.boxShadow='none'">
            </div>

            <div style="display: flex; justify-content: center; margin-top: 20px;">
                <input type="submit" value="Delete Driver" 
                    style="background: linear-gradient(135deg, #e74c3c, #c0392b); color: white; border: none; padding: 12px 25px; border-radius: 8px; font-size: 0.95rem; cursor: pointer; transition: all 0.3s ease;"
                    onmouseover="this.style.transform='translateY(-2px)'; this.style.boxShadow='0 5px 15px rgba(231, 76, 60, 0.4)'"
                    onmouseout="this.style.transform='none'; this.style.boxShadow='none'">
            </div>
        </form>

        <div style="text-align: center; margin-top: 30px; font-size: 0.85rem; color: #7f8c8d; border-top: 1px solid #eee; padding-top: 20px;">
            <p>Note: This action cannot be undone. All associated trips will be cancelled.</p>
        </div>
    </div>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        /* Warning animation */
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }
        
        img[alt="Warning"] {
            animation: pulse 2s infinite;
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
    </style>
</body>
</html>