<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>About Us - Pahana Book Shop</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
        background-color: #f4f4f9;
        color: #333;
        line-height: 1.6;
    }

    /* Header */
    header {
        background-color: #2c3e50;
        color: #fff;
        padding: 15px 50px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        position: sticky;
        top: 0;
        z-index: 1000;
        box-shadow: 0 2px 5px rgba(0,0,0,0.2);
    }

    header h1 {
        font-size: 28px;
        letter-spacing: 2px;
    }

    nav a {
        color: #fff;
        text-decoration: none;
        margin-left: 20px;
        font-weight: bold;
        transition: color 0.3s;
    }

    nav a:hover {
        color: #e74c3c;
    }

    /* Hero Section */
    .hero {
        background: url('https://images.unsplash.com/photo-1512820790803-83ca734da794?auto=format&fit=crop&w=1470&q=80') no-repeat center center/cover;
        height: 400px;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        text-align: center;
        position: relative;
    }

    .hero::after {
        content: '';
        position: absolute;
        top: 0; left: 0;
        width: 100%; height: 100%;
        background-color: rgba(0,0,0,0.5);
    }

    .hero h2 {
        font-size: 48px;
        z-index: 1;
        animation: slideIn 2s ease-out;
    }

    @keyframes slideIn {
        from { opacity: 0; transform: translateY(-50px);}
        to { opacity: 1; transform: translateY(0);}
    }

    /* About Content */
    .about-section {
        padding: 60px 20px;
        max-width: 1200px;
        margin: auto;
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        gap: 40px;
    }

    .about-text {
        flex: 1 1 500px;
        animation: fadeIn 2s ease;
    }

    .about-text h3 {
        font-size: 32px;
        margin-bottom: 20px;
        color: #e74c3c;
    }

    .about-text p {
        font-size: 18px;
        margin-bottom: 15px;
    }

    .about-image {
        flex: 1 1 400px;
        position: relative;
        overflow: hidden;
        border-radius: 10px;
        animation: fadeIn 2.5s ease;
    }

    .about-image img {
        width: 100%;
        display: block;
        transition: transform 0.5s ease;
    }

    .about-image img:hover {
        transform: scale(1.05);
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(30px);}
        to {opacity: 1; transform: translateY(0);}
    }

    /* Team Section */
    .team {
        background-color: #ecf0f1;
        padding: 60px 20px;
        text-align: center;
    }

    .team h3 {
        font-size: 36px;
        color: #2c3e50;
        margin-bottom: 40px;
    }

    .team-cards {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        gap: 30px;
    }

    .card {
        background-color: #fff;
        width: 250px;
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        transition: transform 0.3s, box-shadow 0.3s;
    }

    .card:hover {
        transform: translateY(-10px);
        box-shadow: 0 10px 20px rgba(0,0,0,0.2);
    }

    .card img {
        width: 100%;
        height: 250px;
        object-fit: cover;
    }

    .card-body {
        padding: 20px;
    }

    .card-body h4 {
        margin-bottom: 10px;
        color: #e74c3c;
    }

    .card-body p {
        font-size: 16px;
        color: #555;
    }

    /* Footer */
    footer {
        background-color: #2c3e50;
        color: #fff;
        padding: 20px 50px;
        display: flex;
        justify-content: space-between;
        flex-wrap: wrap;
        margin-top: 40px;
    }

    footer div {
        margin: 10px 0;
    }

    footer a {
        color: #e74c3c;
        text-decoration: none;
        margin-left: 10px;
    }

    footer a:hover {
        text-decoration: underline;
    }

</style>
</head>
<body>

<!-- Header -->
<header>
    <h1>Pahana Book Shop</h1>
    <nav>
        <a href="index.html">Home</a>
        <a href="shop.html">Shop</a>
        <a href="about.html">About</a>
        <a href="contact.html">Contact</a>
    </nav>
</header>

<!-- Hero Section -->
<section class="hero">
    <h2>About Pahana Book Shop</h2>
</section>

<!-- About Content -->
<section class="about-section">
    <div class="about-text">
        <h3>Our Story</h3>
        <p>Pahana Book Shop was founded with a passion for connecting readers with the perfect book. Over the years, we've grown into a community hub for book lovers, offering a curated selection of titles ranging from timeless classics to contemporary bestsellers.</p>
        <p>We believe that every book has a story to tell and our goal is to help you discover it. From cozy reading nooks to engaging events and workshops, Pahana Book Shop is more than just a store—it's a haven for everyone who loves to read.</p>
    </div>
    <div class="about-image">
        <img src="https://images.unsplash.com/photo-1516979187457-637abb4f9353?auto=format&fit=crop&w=1470&q=80" alt="Book Shop">
    </div>
</section>

<!-- Team Section -->
<section class="team">
    <h3>Meet Our Team</h3>
    <div class="team-cards">
        <div class="card">
            <img src="https://images.unsplash.com/photo-1607746882042-944635dfe10e?auto=format&fit=crop&w=400&q=80" alt="Team Member">
            <div class="card-body">
                <h4>Jane Doe</h4>
                <p>Founder & CEO - Passionate about connecting people with books and creating a community space for readers.</p>
            </div>
        </div>
        <div class="card">
            <img src="https://images.unsplash.com/photo-1595152772835-219674b2a8a0?auto=format&fit=crop&w=400&q=80" alt="Team Member">
            <div class="card-body">
                <h4>John Smith</h4>
                <p>Store Manager - Ensures smooth operations and helps customers find exactly what they're looking for.</p>
            </div>
        </div>
        <div class="card">
            <img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80" alt="Team Member">
            <div class="card-body">
                <h4>Mary Johnson</h4>
                <p>Events Coordinator - Organizes book launches, reading sessions, and workshops for our community.</p>
            </div>
        </div>
    </div>
</section>

<!-- Footer -->
<footer>
    <div>
        <h3>Pahana Book Shop</h3>
        <p>123 Book Street, Knowledge City<br>
        Email: info@pahanabookshop.com</p>
    </div>
    <div>
        <h3>Quick Links</h3>
        <a href="index.html">Home</a>
        <a href="shop.html">Shop</a>
        <a href="about.html">About</a>
        <a href="contact.html">Contact</a>
    </div>
    <div>
        <h3>Follow Us</h3>
        <a href="#">Facebook</a>
        <a href="#">Instagram</a>
        <a href="#">Twitter</a>
    </div>
</footer>

</body>
</html>
    