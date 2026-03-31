<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.user, service.services" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User List</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<style>
    body { background-color: #f4f6f9; font-family: Arial, sans-serif; }
    .container { margin-top: 50px; max-width: 900px; }
    .card { border-radius: 15px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
    .btn-custom { border-radius: 10px; }
</style>
<script>
function confirmDelete(userid) {
    Swal.fire({
        title: 'Are you sure?',
        text: "This user will be permanently deleted!",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#d33',
        cancelButtonColor: '#6c757d',
        confirmButtonText: 'Yes, delete it!'
    }).then((result) => {
        if (result.isConfirmed) {
            window.location.href = "DeleteUserServlet?userid=" + userid;
        }
    });
}

function loadUsers() {
    Swal.fire({
        title: 'Refreshing...',
        text: 'User list is being reloaded',
        icon: 'info',
        showConfirmButton: false,
        timer: 1200
    }).then(() => {
        window.location.reload();
    });
}
</script>
</head>
<body>

<div class="container">
    <div class="card p-4">
        <h2 class="text-center mb-4">User Details</h2>
        <div class="mb-3 text-center">
            <button class="btn btn-primary btn-custom" onclick="loadUsers()">Load Users</button>
        </div>
        
        <table class="table table-bordered table-striped">
            <thead class="table-dark">
                <tr>
                    <th>User ID</th>
                    <th>Name</th>
                    <th>Address</th>
                    <th>Telephone</th>
                    <th>Email</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
            <%
                services serve = new services();
                List<user> userList = serve.getAllUsers(); // call service method
                if(userList != null) {
                    for(user u : userList) {
            %>
                <tr>
                    <td><%=u.getUserid()%></td>
                    <td><%=u.getName()%></td>
                    <td><%=u.getAddress()%></td>
                    <td><%=u.getTel()%></td>
                    <td><%=u.getEmail()%></td>
                    <td>
                        <button class="btn btn-danger btn-sm" onclick="confirmDelete(<%=u.getUserid()%>)">Delete</button>
                    </td>
                </tr>
            <%
                    }
                }
            %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
