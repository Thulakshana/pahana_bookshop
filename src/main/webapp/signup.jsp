<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<style>
    body {
        background-color: #f4f6f9;
        font-family: Arial, sans-serif;
    }
    .container {
        margin-top: 50px;
        max-width: 600px;
    }
    .card {
        border-radius: 15px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }
    .btn-custom {
        border-radius: 10px;
    }
</style>
<script>
    function showNotification(event) {
        event.preventDefault(); // stop immediate submission

        // Simple validation (optional)
        let name = document.getElementById("name").value;
        let email = document.getElementById("email").value;

        if (name === "" || email === "") {
            alert("⚠️ Please fill all required fields!");
            return false;
        }

        // Success popup
        alert("✅ User registration submitted successfully!");

        // Submit the form after showing popup
        event.target.submit();
    }
</script>
</head>
<body>

<div class="container">
    <div class="card p-4">
        <h2 class="text-center mb-4">User Registration</h2>
        <form method="post" action="sign" onsubmit="showNotification(event)">
            <div class="mb-3">
                <label for="userid" class="form-label">User ID</label>
                <input type="number" class="form-control" id="userid" name="userid" required>
            </div>

            <div class="mb-3">
                <label for="name" class="form-label">Full Name</label>
                <input type="text" class="form-control" id="name" name="name" required>
            </div>

            <div class="mb-3">
                <label for="address" class="form-label">Address</label>
                <textarea class="form-control" id="address" name="address" rows="2" required></textarea>
            </div>

            <div class="mb-3">
                <label for="tel" class="form-label">Telephone</label>
                <input type="number" class="form-control" id="tel" name="tel" required>
            </div>

            <div class="mb-3">
                <label for="email" class="form-label">Email Address</label>
                <input type="email" class="form-control" id="email" name="email" required>
            </div>

            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" class="form-control" id="password" name="password" required>
            </div>

            <div class="text-center">
                <button type="submit" class="btn btn-primary btn-custom">Register</button>
              
            </div>
        </form>
    </div>
</div>

</body>
</html>
