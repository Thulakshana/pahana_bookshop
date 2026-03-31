<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.book, service.services" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home - Pahana Book Shop</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<style>
    body {
        background-color: #f4f6f9;
        font-family: Arial, sans-serif;
    }
    .book-card {
        border-radius: 15px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        overflow: hidden;
        transition: transform 0.2s;
    }
    .book-card:hover {
        transform: translateY(-5px);
    }
    .book-img {
        height: 200px;
        object-fit: cover;
    }
    .card-title {
        font-size: 1.2rem;
        font-weight: bold;
    }
    .card-text {
        font-size: 0.95rem;
    }
</style>
</head>
<body>

<div class="container mt-4">
    <h1 class="text-center mb-4">Welcome to Pahana Book Shop</h1>

    <div class="row g-4">
        <%
            services bookService = new services();
            List<book> bookList = bookService.getAllBooks();

            if (bookList != null && !bookList.isEmpty()) {
                for (book bk : bookList) {
        %>
        <div class="col-md-4 col-sm-6">
            <div class="card book-card">
            <img src="images/default.jpg" 
     class="card-img-top book-img" 
     alt="Book Image">
            
             
                
                <div class="card-body">
                    <h5 class="card-title"><%= bk.getTitle() %></h5>
                    <p class="card-text"><strong>Author:</strong> <%= bk.getAuthor() %></p>
                    <p class="card-text"><strong>Price:</strong> $<%= bk.getPrice() %></p>
                    <p class="card-text"><small><%= bk.getCategory() %> | <%= bk.getLanguage() %></small></p>
                    <p class="card-text"><%= bk.getDescription() != null ? bk.getDescription() : "" %></p>
                     <button type="button" class="btn btn-primary btn-custom" onclick="window.location.href='billing.jsp'">
    genarate bill
</button>
                     
                </div>
            </div>
        </div>
        <% 
                }
            } else { 
        %>
        <div class="col-12 text-center">
            <p>No books available. Please add some books.</p>
        </div>
        <% } %>
    </div>
</div>

</body>
</html>
