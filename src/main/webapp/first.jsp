<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
           
        </ul>
    </nav>
</header>

<section id="hero" class="hero d-flex align-items-center justify-content-center text-center text-light">
    <div>
        <h1 class="display-4 fw-bold mb-3 animate-slide">Welcome to Pahana Book Shop</h1>
        <p class="lead mb-4 animate-fade">Where education meets innovation. Discover books, knowledge, and more.</p>
        <a href="login.jsp" class="btn btn-primary btn-lg animate-bounce">Admin</a>
        <hr>
        <a href="userlog.jsp" class="btn btn-primary btn-lg animate-bounce">User</a>
        
    </div>
</section>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="js/home.js"></script>
</body>
</html>
