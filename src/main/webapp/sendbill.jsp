<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Send Bill</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body style="background-color:#f4f6f9;">
<div class="container mt-4">
    <div class="card p-4">
        <h2 class="mb-4">Send Bill by Email</h2>
        <form action="sendbill" method="post">
            <div class="mb-3">
                <label class="form-label">Book ID</label>
                <input type="number" class="form-control" name="bookid" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Book Title</label>
                <input type="text" class="form-control" name="title" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Quantity</label>
                <input type="number" class="form-control" name="count" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Total Price</label>
                <input type="number" class="form-control" name="total" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Customer Email</label>
                <input type="email" class="form-control" name="email" required>
            </div>
            <button type="submit" class="btn btn-primary">Send Bill</button>
        </form>
    </div>
</div>
</body>
</html>
