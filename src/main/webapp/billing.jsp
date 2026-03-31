<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book Billing</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body style="background-color: #f4f6f9;">

<div class="container mt-5">
  <div class="card p-4 shadow-lg rounded">
    <h2 class="text-center mb-4">Generate Book Bill</h2>
   <form method="post" action="BillingServlet">
    <div class="mb-3">
        <label for="bookid" class="form-label">Book ID</label>
        <input type="number" class="form-control" id="bookid" name="bookid" required>
    </div>
    <div class="mb-3">
        <label for="count" class="form-label">Quantity</label>
        <input type="number" class="form-control" id="count" name="count" required>
    </div>
    <div class="text-center">
        <button type="submit" class="btn btn-success">Generate Bill</button>
        <hr>
        
    </div>
</form>
<button type="submit" class="btn btn-success" onclick="window.location.href='sendbill.jsp'">Get email</button>
  </div>
</div>

<!-- SweetAlert Popup Notifications -->
<%
   String status = request.getParameter("status");
   if(status != null){
%>
<script>
document.addEventListener("DOMContentLoaded", function(){
    <% if("success".equals(status)) { %>
        Swal.fire({
            icon: 'success',
            title: 'Bill Generated!',
            text: 'The book bill has been generated successfully.'
        });
    <% } else if("error".equals(status)) { %>
        Swal.fire({
            icon: 'error',
            title: 'Failed!',
            text: 'Something went wrong while generating the bill.'
        });
    <% } else if("invalid".equals(status)) { %>
        Swal.fire({
            icon: 'warning',
            title: 'Invalid Data',
            text: 'Please check the Book ID or Quantity.'
        });
    <% } %>
});
</script>
<%
   }
%>

</body>
</html>
