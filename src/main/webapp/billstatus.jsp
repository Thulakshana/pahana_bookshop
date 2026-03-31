<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Bill Status</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body style="background-color:#f4f6f9;">
<div class="container mt-4">
    <div class="alert <%= (Boolean.TRUE.equals(request.getAttribute("sent"))) ? "alert-success" : "alert-danger" %>">
        <%= (Boolean.TRUE.equals(request.getAttribute("sent"))) ? 
             "Bill has been sent successfully!" : 
             "Failed to send the bill. Please try again." %>
    </div>
    <a href="sendbill.jsp" class="btn btn-secondary">Back</a>
</div>
</body>
</html>
