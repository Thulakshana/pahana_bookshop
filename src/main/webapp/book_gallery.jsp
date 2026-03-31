<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.book, service.services" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Book Gallery - Pahana Book Shop</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/book_gallery.css">
</head>
<body>

<!-- Header -->
<header class="gallery-header p-3 bg-dark text-light text-center shadow-sm">
    <h1>Pahana Book Shop - Gallery</h1>
    <p class="lead">Explore our wide collection of books</p>
</header>

<!-- Gallery Container -->
<div class="container my-5">
    <div class="row g-4">
        <%
            services bookService = new services();
            List<book> bookList = bookService.getAllBooks();

            if (bookList != null && !bookList.isEmpty()) {
                for (book bk : bookList) {
        %>
        <div class="col-md-4 col-sm-6">
            <div class="card book-card h-100">
                <img src="images/default.jpg" class="card-img-top book-img" alt="Book Image">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title"><%= bk.getTitle() %></h5>
                    <p class="card-text"><strong>Author:</strong> <%= bk.getAuthor() %></p>
                    <p class="card-text"><strong>Price:</strong> $<%= bk.getPrice() %></p>
                    <p class="card-text text-muted"><small><%= bk.getCategory() %> | <%= bk.getLanguage() %></small></p>
                    <p class="card-text flex-grow-1"><%= bk.getDescription() != null ? bk.getDescription() : "" %></p>
                    <button type="button" class="btn btn-primary mt-3" onclick="window.location.href='billing.jsp'">
                        Generate Bill
                    </button>
                </div>
            </div>
        </div>
        <%
                }
            } else {
        %>
        <div class="col-12 text-center">
            <p class="text-muted">No books available. Please add some books.</p>
        </div>
        <% } %>
    </div>
</div>

<!-- Footer -->
<footer class="bg-dark text-light text-center p-3 mt-5">
    <small>&copy; 2025 Pahana Book Shop. All Rights Reserved.</small>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="js/book_gallery.js"></script>
</body>
</html>
