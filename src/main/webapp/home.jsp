<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Session validation using existing implicit session object
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("userlog.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pahana Book Shop - Home</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/home.css">
</head>
<body>
<header class="navbar navbar-expand-lg navbar-dark bg-dark shadow sticky-top px-4">
    <a class="navbar-brand fw-bold" href="#">Pahana Book Shop</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
        <span class="navbar-toggler-icon"></span>
    </button>
    <nav class="collapse navbar-collapse" id="navMenu">
        <ul class="navbar-nav ms-auto">
            
            <li class="nav-item"><a class="nav-link" href="first.jsp">LOG OUT</a></li>
        </ul>
    </nav>
</header>

<section id="hero" class="hero d-flex align-items-center justify-content-center text-center text-light">
    <div>
        <h1 class="display-4 fw-bold mb-3 animate-slide">Welcome to Pahana Book Shop</h1>
        <p class="lead mb-4 animate-fade">Where education meets innovation. Discover books, knowledge, and more.</p>
        <a href="#features" class="btn btn-primary btn-lg animate-bounce">Explore</a>
    </div>
</section>

<section id="features" class="features py-5 bg-dark text-light text-center">
    <div class="container">
        <h2 class="mb-4">WE CAN DO</h2>
        <div class="row g-4">
           <div class="col-md-4">
    <div class="feature-card p-4 h-100 rounded shadow" style="cursor:pointer;" onclick="window.location.href='addbook.jsp'">
        <h4>ADD BOOKS</h4>
        <p>Thousands of books across multiple genres and fields to fuel your growth.</p>
    </div>
</div>
           
            <div class="col-md-4">
                <div class="feature-card p-4 h-100 rounded shadow" style="cursor:pointer;" onclick="window.location.href='book_gallery.jsp'">
                    <h4>Shop Now</h4>
                    <p>Study materials, guides, and interactive learning tools for students and professionals.</p>
                </div>
            </div>
            <div class="col-md-4">
                 <div class="feature-card p-4 h-100 rounded shadow" style="cursor:pointer;" onclick="window.location.href='about.jsp'">
                    <h4>Get Help</h4>
                   
                    <p>Tailored packages and knowledge hubs for startups and enterprises.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<section id="about" class="about py-5 text-center bg-secondary text-light">
    <div class="container">
        <h2 class="mb-3">About Us</h2>
        <p class="mx-auto" style="max-width: 600px;">
            Pahana Book Shop blends education, innovation, and accessibility. Our mission is to support learners,
            startups, and enterprises through curated knowledge and cutting-edge resources.
        </p>
    </div>
</section>

<section id="contact" class="contact py-5 text-light bg-dark text-center">
    <div class="container">
        <h2>Contact Us</h2>
        <p>Email: <a href="mailto:info@pahanabookshop.com" class="text-decoration-none text-info">info@pahanabookshop.com</a></p>
        <p>Phone: +94 123 456 789</p>
        <p>Address: 123 Knowledge Lane, Colombo</p>
    </div>
</section>

<footer class="footer bg-black text-center text-light py-3">
    <p>&copy; 2025 Pahana Book Shop. All rights reserved.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="js/home.js"></script>
</body>
</html>
