<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Pahana Book Shop</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/admin_home.css">
</head>
<body>
<div class="d-flex">
    <!-- Sidebar -->
    <aside class="sidebar bg-dark text-light p-3">
        <h3 class="text-center mb-4">Admin Panel</h3>
        <nav class="nav flex-column">
           
            <a href="first.jsp" class="nav-link text-danger mt-auto">Logout</a>
        </nav>
    </aside>

    <!-- Main content -->
    <main class="flex-grow-1">
        <!-- Top bar -->
        <header class="topbar bg-secondary text-light p-3 d-flex justify-content-between align-items-center shadow-sm">
            <h4 class="m-0">Dashboard</h4>
            <div class="admin-info">
                <span class="me-3">Welcome, Admin</span>
                <img src="https://via.placeholder.com/40" class="rounded-circle" alt="Admin">
            </div>
        </header>

        <!-- Content area -->
        <section class="content p-4">
            <div class="row g-4">
               <div class="col-md-3">
    <div class="card bg-dark text-light p-3 shadow-sm dashboard-card" 
         style="cursor: pointer;" 
         onclick="window.location.href='addbook.jsp'">
        <h5></h5>
        <p class="display-6 fw-bold">ADD BOOK</p>
    </div>
</div>
               
               <div class="col-md-3">
    <div class="card bg-dark text-light p-3 shadow-sm dashboard-card" 
         style="cursor: pointer;" 
         onclick="window.location.href='updatebook.jsp'">
        <h5></h5>
        <p class="display-6 fw-bold">Update Book</p>
    </div>
</div>
               
               <div class="col-md-3">
    <div class="card bg-dark text-light p-3 shadow-sm dashboard-card" 
         style="cursor: pointer;" 
         onclick="window.location.href='booklist.jsp'">
        <h5></h5>
        <p class="display-6 fw-bold">Remove Book</p>
    </div>
</div>
               
               <div class="col-md-3">
    <div class="card bg-dark text-light p-3 shadow-sm dashboard-card" 
         style="cursor: pointer;" 
         onclick="window.location.href='userList.jsp'">
        <h5></h5>
        <p class="display-6 fw-bold">Manage User</p>
    </div>
</div>
               
            </div>

            <div class="mt-5">
                <h5 class="mb-3">Recent Activities</h5>
                <table class="table table-dark table-hover table-striped align-middle">
                    <thead>
                        <tr>
                            <th>Activity</th>
                            <th>User</th>
                            <th>Date</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>Added new product</td>
                            <td>Admin</td>
                            <td>2025-08-24</td>
                            <td><span class="badge bg-success">Completed</span></td>
                        </tr>
                        <tr>
                            <td>Updated inventory</td>
                            <td>Admin</td>
                            <td>2025-08-23</td>
                            <td><span class="badge bg-info">In Progress</span></td>
                        </tr>
                        <tr>
                            <td>Processed order</td>
                            <td>Supplier1</td>
                            <td>2025-08-22</td>
                            <td><span class="badge bg-warning">Pending</span></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </section>
    </main>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="js/admin_home.js"></script>
</body>
</html>
