<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>File Complaint</title>
    <script src="js/validation.js"></script>
    <link rel="stylesheet" href="css/styles.css">
    <style>
        /* ----- Header CSS ----- */
        header {
            background-color: #004d99;
            color: white;
            padding: 15px 0px;
        }

        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            max-width: 1200px;
            margin: 0 auto;
        }

        .logo-container {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .logo {
            width: 40px;
            height: 40px;
            border-radius: 50%;
        }

        .system-name {
            font-size: 1.2rem;
            font-weight: bold;
            color: white;
        }

        .nav-links {
            display: flex;
            gap: 40px;
            list-style: none;
            margin: 0;
            padding: 0;
        }

        .nav-links li a {
            color: white;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
        }

        .nav-links li a:hover {
            color: #ffcc00;
        }

        .nav-links li a.active {
            font-weight: bold;
        }

        /* ----- Footer CSS ----- */
        footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #004d99;
            color: white;
            padding: 15px 20px;
        }

        footer p {
            margin: 0;
        }

        .social-media {
            display: flex;
            gap: 15px;
        }

        .social-media a img {
            width: 24px;
            height: 24px;
            transition: transform 0.3s ease;
        }

        .social-media a img:hover {
            transform: scale(1.2);
        }

        /* Optional styling for form */
        form {
            max-width: 600px;
            margin: 30px auto;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 10px;
            background-color: #f9f9f9;
        }

        input[type="text"], input[type="email"], input[type="date"], textarea, select {
            width: 100%;
            margin: 8px 0;
            padding: 8px;
            box-sizing: border-box;
        }

        input[type="submit"] {
            background-color: #004d99;
            color: white;
            border: none;
            padding: 10px 20px;
            cursor: pointer;
            border-radius: 5px;
        }

        input[type="submit"]:hover {
            background-color: #003366;
        }

        h2 {
            text-align: center;
        }
    </style>
</head>
<body>

<!-- Header -->
<header>
    <nav>
        <div class="logo-container">
            <img src="https://marketplace.canva.com/EAF5lVrtgYg/1/0/1600w/canva-blue-and-orange-logistics-logo-rOf-eNSosdE.jpg" alt="System Logo" class="logo" />
            <span class="system-name">GoFleet</span>
        </div>
        <ul class="nav-links">
            <li><a href="home.jsp">Home</a></li>
            <li><a href="about.jsp">About Us</a></li>
            <li><a href="rides.html">Book a Ride</a></li>
            <li><a href="contact.jsp">Contact Us</a></li>
            <li><a href="payment.html">Payment</a></li>
            <li><a href="choice.jsp" class="active">Accounts</a></li>
        </ul>
    </nav>
</header>

<!-- Complaint Form -->
<h2>Complaint Form</h2>
<form action="ComplaintController" method="post" onsubmit="return validateForm()">
    <input type="hidden" name="action" value="add" />
    Name: <input type="text" name="customerName" required><br>
    Phone: <input type="text" name="phone" maxlength="10" required><br>
    Email: <input type="email" name="email" required><br>
    Date of Incident: <input type="date" name="incidentDate" required><br>
    Vehicle Type:
    <select name="vehicleType">
        <option>Tree-wheel</option>
        <option>Bike</option>
        <option>Car</option>
        <option>Van</option>
    </select><br>
    Complaint Type:<br>
    <input type="checkbox" name="complaintType" value="Rude/Unprofessional Behavior"> Rude/Unprofessional Behavior<br>
    <input type="checkbox" name="complaintType" value="Safety Concern"> Safety Concern<br>
    <input type="checkbox" name="complaintType" value="Cleanliness Issues"> Cleanliness Issues<br>
    <input type="checkbox" name="complaintType" value="Overcharging"> Overcharging<br>
    <input type="checkbox" name="complaintType" value="Route Deviation"> Route Deviation<br>
    <input type="checkbox" name="complaintType" value="Lost Item"> Lost Item<br>
    <input type="checkbox" name="complaintType" value="Discrimination"> Discrimination<br>
    <input type="checkbox" name="complaintType" value="Other"> Other: <input type="text" name="otherComplaint"><br>
    Vehicle Number Plate: <input type="text" name="vehiclePlate" required><br>
    Driver Name: <input type="text" name="driverName"><br>
    Details:<br><textarea name="details" required></textarea><br>
    <input type="submit" value="Submit Complaint">
</form>

<!-- Footer -->
<footer>
    <p>&copy; 2025 Online Transport System. All Rights Reserved.</p>
    <div class="social-media">
        <a href="https://facebook.com" target="_blank">
            <img src="https://logowik.com/content/uploads/images/t_672_fb_icon.jpg" alt="Facebook" />
        </a>
        <a href="https://twitter.com" target="_blank">
            <img src="https://cdn-icons-png.flaticon.com/512/124/124021.png" alt="Twitter" />
        </a>
        <a href="https://instagram.com" target="_blank">
            <img src="https://e7.pngegg.com/pngimages/722/1011/png-clipart-logo-icon-instagram-logo-instagram-logo-purple-violet-thumbnail.png" alt="Instagram" />
        </a>
    </div>
</footer>

</body>
</html>