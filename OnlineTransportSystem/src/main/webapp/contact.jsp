<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Contact Us</title>

<style>
/* RESET */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
}

/* BODY */
body {
    background: linear-gradient(
        rgba(0, 77, 153, 0.35),
        rgba(0, 77, 153, 0.35)
    ),
    url('https://img.freepik.com/premium-photo/website-internet-contact-us-page-concept-with-phone-chat-email-icons-symbol-telephone-mail-mobile-phone-website-page-contact-us-wide-web-banner-copy-space-blue-background_256259-2446.jpg');
    background-size: cover;
    background-position: center;
}


/* HEADER */
header {
    background-color: #004d99;
    padding: 15px 0;
}

nav {
    max-width: 1200px;
    margin: auto;
    display: flex;
    justify-content: space-between;
    align-items: center;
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
    color: white;
    font-size: 1.2rem;
    font-weight: bold;
}

.nav-links {
    display: flex;
    gap: 30px;
    list-style: none;
}

.nav-links a {
    color: white;
    text-decoration: none;
    font-weight: 500;
}

.nav-links a:hover,
.nav-links a.active {
    color: #ffcc00;
}

/* CONTACT SECTION */
.contact-wrapper {
    flex: 1;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 40px 15px;
}

.contact {
    width: 100%;
    max-width: 480px;
    background: white;
    padding: 35px;
    border-radius: 20px;
    box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
    animation: fadeIn 0.6s ease-in-out;
}

.contact h2 {
    margin-bottom: 25px;
    color: #004d99;
    font-size: 2rem;
}

.contact form div {
    margin-bottom: 15px;
    text-align: left;
}

.contact label {
    font-weight: bold;
    margin-bottom: 5px;
    display: block;
}

.contact input,
.contact textarea {
    width: 100%;
    padding: 10px;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 1rem;
}

.contact textarea {
    resize: none;
    height: 80px;
}

.btn-primary {
    margin-top: 10px;
    width: 100%;
    padding: 12px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 30px;
    font-size: 1rem;
    cursor: pointer;
}

.btn-primary:hover {
    background-color: #0056b3;
}

/* FOOTER */
footer {
    background-color: #004d99;
    color: white;
    padding: 15px 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.social-media {
    display: flex;
    gap: 15px;
}

.social-media img {
    width: 24px;
    height: 24px;
    transition: transform 0.3s ease;
}

.social-media img:hover {
    transform: scale(1.2);
}

/* ANIMATION */
@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(25px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* RESPONSIVE */
@media (max-width: 600px) {
    nav {
        flex-direction: column;
        gap: 15px;
    }

    .nav-links {
        flex-wrap: wrap;
        justify-content: center;
        gap: 15px;
    }

    footer {
        flex-direction: column;
        gap: 10px;
        text-align: center;
    }
}
</style>
</head>

<body>

<header>
<nav>
    <div class="logo-container">
        <img src="https://marketplace.canva.com/EAF5lVrtgYg/1/0/1600w/canva-blue-and-orange-logistics-logo-rOf-eNSosdE.jpg" class="logo">
        <span class="system-name">GoFleet</span>
    </div>
    <ul class="nav-links">
        <li><a href="home.jsp" class="active">Home</a></li>
        <li><a href="about.jsp">About Us</a></li>
        <li><a href="Ridebooking.jsp">Book a Ride</a></li>
        <li><a href="contact.jsp">Contact Us</a></li>
        <li><a href="complaint.jsp">Complaints</a></li>
        <li><a href="account.jsp">Account</a></li>
        <li><a href="DataForm.jsp">Driver</a></li>
    </ul>
</nav>
</header>

<section class="contact-wrapper">
<div class="contact">
    <h2>Contact Us</h2>
    <form>
        <div>
            <label>Name</label>
            <input type="text" required>
        </div>
        <div>
            <label>Email</label>
            <input type="email" required>
        </div>
        <div>
            <label>Contact Number</label>
            <input type="tel" required>
        </div>
        <div>
            <label>Message</label>
            <textarea required></textarea>
        </div>
        <button type="submit" class="btn-primary">Submit</button>
    </form>
</div>
</section>

<footer>
<p>&copy; 2025 Online Transport System. All Rights Reserved.</p>
<div class="social-media">
    <a href="https://facebook.com" target="_blank"><img src="https://logowik.com/content/uploads/images/t_672_fb_icon.jpg"></a>
    <a href="https://twitter.com" target="_blank"><img src="https://cdn-icons-png.flaticon.com/512/124/124021.png"></a>
    <a href="https://instagram.com" target="_blank"><img src="https://e7.pngegg.com/pngimages/722/1011/png-clipart-logo-icon-instagram-logo-instagram-logo-purple-violet-thumbnail.png"></a>
</div>
</footer>

</body>
</html>
