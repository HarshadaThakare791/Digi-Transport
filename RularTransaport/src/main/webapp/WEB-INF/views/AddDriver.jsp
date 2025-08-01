<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Digi Transport - Add Driver</title>
<style>
    /* Core Styles - Apply to all pages */
    :root {
        --primary-color: #4285f4;
        --primary-dark: #3367d6;
        --success-color: #34a853;
        --warning-color: #fbbc05;
        --danger-color: #ea4335;
        --text-dark: #2c3e50;
        --text-medium: #34495e;
        --text-light: #7f8c8d;
        --border-color: #e0e0e0;
        --bg-light: #f5f7fa;
    }
    
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }
    
    body {
        font-family: 'Poppins', sans-serif;
        background-color: var(--bg-light);
        color: var(--text-medium);
        line-height: 1.6;
        padding: 20px;
        min-height: 100vh;
    }
    
    .container {
        max-width: 1200px;
        margin: 0 auto;
        background-color: white;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    }
    
    h1, h2, h3 {
        color: var(--text-dark);
        margin-bottom: 20px;
    }
    
    h2 {
        text-align: center;
        font-size: 28px;
        border-bottom: 2px solid var(--primary-color);
        padding-bottom: 10px;
        margin-bottom: 25px;
    }
    
    /* Form Styles */
    .form-container {
        max-width: 500px;
        margin: 30px auto;
        padding: 30px;
        background: white;
        border-radius: 10px;
        box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
    }
    
    .form-header {
        text-align: center;
        margin-bottom: 30px;
    }
    
    .form-header img {
        width: 60px;
        height: 60px;
        margin-bottom: 15px;
    }
    
    .form-group {
        margin-bottom: 20px;
    }
    
    label {
        display: block;
        margin-bottom: 8px;
        font-weight: 500;
        color: var(--text-medium);
    }
    
    input[type="text"],
    input[type="email"],
    input[type="password"],
    input[type="date"],
    input[type="time"],
    select {
        width: 100%;
        padding: 12px 15px;
        border: 1px solid var(--border-color);
        border-radius: 6px;
        font-size: 16px;
        transition: all 0.3s;
    }
    
    input:focus,
    select:focus {
        border-color: var(--primary-color);
        outline: none;
        box-shadow: 0 0 0 3px rgba(66, 133, 244, 0.2);
    }
    
    /* Button Styles */
    .btn {
        display: inline-block;
        padding: 12px 25px;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.3s;
        text-align: center;
        text-decoration: none;
    }
    
    .btn-primary {
        background-color: var(--primary-color);
        color: white;
    }
    
    .btn-primary:hover {
        background-color: var(--primary-dark);
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(66, 133, 244, 0.4);
    }
    
    .btn-danger {
        background-color: var(--danger-color);
        color: white;
    }
    
    .btn-danger:hover {
        background-color: #d33426;
    }
    
    .btn-warning {
        background-color: var(--warning-color);
        color: #202124;
    }
    
    .btn-warning:hover {
        background-color: #e8ac04;
    }
    
    /* Table Styles */
    table {
        width: 100%;
        border-collapse: collapse;
        margin: 20px 0;
        font-size: 14px;
    }
    
    th, td {
        padding: 12px 15px;
        text-align: left;
        border-bottom: 1px solid var(--border-color);
    }
    
    th {
        background-color: var(--primary-color);
        color: white;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }
    
    tr:nth-child(even) {
        background-color: #f8f9fa;
    }
    
    tr:hover {
        background-color: #e8f0fe;
    }
    
    /* Status Indicators */
    .status {
        font-weight: 600;
    }
    
    .status-pending {
        color: var(--warning-color);
    }
    
    .status-active {
        color: var(--success-color);
    }
    
    .status-cancelled {
        color: var(--danger-color);
    }
    
    /* Utility Classes */
    .text-center {
        text-align: center;
    }
    
    .mt-20 {
        margin-top: 20px;
    }
    
    .error-message {
        color: var(--danger-color);
        text-align: center;
        margin-top: 20px;
    }
    
    /* Navigation Links */
    .nav-link {
        display: inline-flex;
        align-items: center;
        color: var(--text-light);
        text-decoration: none;
        transition: color 0.3s;
    }
    
    .nav-link:hover {
        color: var(--primary-color);
    }
    
    .nav-link svg {
        margin-right: 5px;
    }
</style>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
</head>
<body>
    <div class="form-container">
        <div class="form-header">
            <img src="https://cdn-icons-png.flaticon.com/512/3069/3069172.png" alt="Driver">
            <h2>Add New Driver</h2>
            <p>Register driver to your transport network</p>
        </div>

        <form action="AddDriver" method="post">
            <div class="form-group">
                <label for="Dname">Driver Name</label>
                <input type="text" id="Dname" name="Dname" placeholder="Enter driver name" required>
            </div>

            <div class="form-group">
                <label for="Dcontact">Contact Number</label>
                <input type="text" id="Dcontact" name="Dcontact" placeholder="Enter contact number" required>
            </div>

            <div class="form-group">
                <label for="vehicle">Vehicle Number</label>
                <input type="text" id="vehicle" name="vehicle" placeholder="Enter vehicle number" required>
            </div>

            <div class="form-group">
                <label for="Demail">Email Address</label>
                <input type="email" id="Demail" name="Demail" placeholder="Enter email" required>
            </div>

            <div class="form-group">
                <label for="Dpassword">Password</label>
                <input type="password" id="Dpassword" name="Dpassword" placeholder="Enter password" required>
            </div>

            <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 25px;">
                <a href="AdminDashboardOpen" class="nav-link">
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" viewBox="0 0 16 16">
                        <path fill-rule="evenodd" d="M15 8a.5.5 0 0 0-.5-.5H2.707l3.147-3.146a.5.5 0 1 0-.708-.708l-4 4a.5.5 0 0 0 0 .708l4 4a.5.5 0 0 0 .708-.708L2.707 8.5H14.5A.5.5 0 0 0 15 8z"/>
                    </svg>
                    Go to Dashboard
                </a>
                <input type="submit" value="Add Driver" class="btn btn-primary">
            </div>
        </form>

        <p class="error-message">
            <%= request.getAttribute("error") != null ? request.getAttribute("error") : "" %>
        </p>
    </div>
</body>
</html>