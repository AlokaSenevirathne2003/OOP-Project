<%--

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Enter Transport Details</h2>
	<form action="InsertServlet" method="post">
  <table>
    <tr>
      <td>Full Name:</td>
      <td><input type="text" name="fullname" required /></td>
    </tr>
    <tr>
      <td>Email:</td>
      <td><input type="text" name="email" required /></td>
    </tr>
    <tr>
      <td>Phone Number:</td>
      <td><input type="text" name="phone_number" required /></td>
    </tr>
    <tr>
      <td>Pickup Location:</td>
      <td><input type="text" name="pickup_location" required /></td>
    </tr>
    <tr>
      <td colspan="2"><input type="submit" value="Submit"></td>
    </tr>
  </table>
	 </form>
</body>
</html>

 --%>
 
 <!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Account Profile - Online Transport System</title>
    <link rel="stylesheet" href="account-profile.css" />
    <style>
/* Reset and base styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
}

body {
    display: flex;
    flex-direction: column;
    min-height: 100vh;
    margin: 0;
    background-image: url('https://thumbs.dreamstime.com/b/chiang-mai-thailand-sep-woman-hand-holding-uber-ap-application-startup-page-apple-iphone-display-female-blurred-77861615.jpg');
    background-size: cover;
    background-repeat: no-repeat;
    background-position: center;
    background-attachment: fixed;
    color: #333;
    line-height: 1.6;
}


a {
    text-decoration: none;
    color: inherit;
}

/* Navigation */
/* Navigation */
header {
    background-color: #004d99;
    color: white;
    padding: 15px 0px;
}

nav {
    display: flex;
    justify-content: space-between; /* Pushes logo left and nav-links right */
    align-items: center;
    max-width: 1200px; /* Optional: Limit width for large screens */
    margin: 0 auto; /* Center the nav */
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
    gap: 40px; /* Space between links */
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
    font-weight: bold; /* Highlight active link */
}

/* Buttons */
.btn-primary {
    background-color: #007bff;
    color: white;
    padding: 10px 20px;
    border-radius: 25px;
    display: inline-block;
    transition: background-color 0.3s ease;
}

.btn-primary:hover {
    background-color: #0056b3;
}

/* Section Styling */
.account-profile-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center; /* Add this to center vertically */
    min-height: calc(100vh - 80px); /* Adjust height to fit screen minus header/footer */
    padding: 20px;
    gap: 20px;
}

.account-sections-wrapper {
    display: flex;
    justify-content: center; /* Center the single section */
    align-items: center;     /* Center vertically if needed */
    width: 100%;
    max-width: 600px; /* Set a fixed max width for better form layout */
    margin: 0 auto;
}


.profile-section {
    background-color: white;
    border-radius: 10px;
    padding: 30px;
    width: 600px;         /* Fixed width */
    height: 500px;        /* Fixed height */
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
    display: flex;
    flex-direction: column;
    justify-content: center;
}


.settings-section {
    flex: 1; /* Allow the section to take up equal space */
    max-width: 48%; /* Limit the width to 48% for proper spacing */
    background-color: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    text-align: left;
}

.profile-section h3,
.settings-section h3 {
    text-align: center;
    margin-bottom: 20px;
}

.profile-section form div,
.settings-section form div {
    margin-bottom: 15px;
}

.profile-section label,
.settings-section label {
    display: block;
    font-weight: bold;
    margin-bottom: 5px;
}

.profile-section input,
.settings-section input,
.settings-section select {
    width: 100%;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 1rem;
}

.profile-section button,
.settings-section button {
    width: 100%;
    padding: 10px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 5px;
    font-size: 1rem;
    cursor: pointer;
    transition: background-color 0.3s ease;
}

.profile-section button:hover,
.settings-section button:hover {
    background-color: #0056b3;
}

/* Footer */
footer {
    display: flex;
    justify-content: space-between; /* Space out the text and icons */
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
    gap: 15px; /* Add spacing between icons */
}

.social-media a img {
    width: 24px; /* Set the width of the icons */
    height: 24px; /* Set the height of the icons */
    transition: transform 0.3s ease;
}

.social-media a img:hover {
    transform: scale(1.2); /* Slightly enlarge the icon on hover */
}

/* Responsive stacking on small screens */
@media (max-width: 768px) {
    .account-sections-wrapper {
        flex-direction: column;
        align-items: center;
    }
}

.table-container {
    max-width: 1200px;
    margin: 50px auto;
    background-color: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

th, td {
    padding: 12px 15px;
    border: 1px solid #ccc;
    text-align: center;
}

th {
    background-color: #004d99;
    color: white;
}

tr:nth-child(even) {
    background-color: #f2f2f2;
}

h3 {
    text-align: center;
    color: #004d99;
    margin-bottom: 20px;
}

.action-buttons {
    display: flex;
    gap: 10px;
    justify-content: center;
    flex-wrap: wrap;
}

.action-buttons button {
    padding: 8px 16px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    transition: background-color 0.3s ease;
}

.action-buttons button:hover {
    background-color: #0056b3;
}
    </style>
  </head>
  <body>
    <header>
      <nav>
      <div class="logo-container">
          <img src="https://marketplace.canva.com/EAF5lVrtgYg/1/0/1600w/canva-blue-and-orange-logistics-logo-rOf-eNSosdE.jpg" alt="System Logo" class="logo" />
          <span class="system-name">GoFleet</span>
        </div>
        <ul class="nav-links">
          <li><a href="home.jsp">Home</a></li>
          <li><a href="about.jsp">About Us</a></li>
          <li><a href="Ridebooking.jsp">Book a Ride</a></li>
          <li><a href="contact.jsp">Contact Us</a></li>
          <li><a href="payment.html">Payment</a></li>
          <li><a href="choice.jsp" class="active">Accounts</a></li>
        </ul>
      </nav>
    </header>

    <main class="account-profile-container">
      <h2>My Transport Account</h2>

      <div class="account-sections-wrapper">
        <!-- User Profile Section -->
        <section class="profile-section">
          <h3>Profile Information</h3>
          <form id="profile-form" action="InsertServlet" method="post">
            <div>
              <label for="fullname">Full Name:</label>
              <input type="text" id="fullname" name="fullname" required />
            </div>

            <div>
              <label for="email">Email:</label>
              <input type="email" id="email" name="email" required />
            </div>

            <div>
              <label for="phone_number">Phone Number:</label>
              <input type="tel" id="phone_number" name="phone_number" required />
            </div>

            <div>
              <label for="pickup_location">Pickup Location:</label>
              <input type="text" id="pickup_location" name="pickup_location" required />
            </div>

            <button type="submit" class="btn-primary">Save Profile</button>
          </form>
        </section>
      </div>
    </main>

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