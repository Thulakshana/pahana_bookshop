<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*,model.book" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book List</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<script>
$(document).ready(function () {
    if ($('#bookTable').length) {
        $('#bookTable').DataTable();
    }
});
</script>
</head>
<body class="p-4 bg-light">

<div class="container">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="m-0">Book List</h2>
        <!-- Load Books Button (calls servlet via GET) -->
        <form action="${pageContext.request.contextPath}/BookListServlet" method="get" class="m-0">
            <button type="submit" class="btn btn-primary">Load Books</button>
        </form>
    </div>

    <%
        List<book> books = (List<book>) request.getAttribute("books");
        if (books == null) {
    %>
        <div class="alert alert-info">Click <strong>Load Books</strong> to fetch the latest list.</div>
    <%
        } else if (books.isEmpty()) {
    %>
        <div class="alert alert-warning">No books found in the database.</div>
    <%
        } else {
    %>

    <table id="bookTable" class="table table-striped table-bordered">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Author</th>
                <th>Publisher</th>
                <th>Category</th>
                <th>Edition</th>
                <th>Language</th>
                <th>Description</th>
                <th>Image</th>
                <th>Price</th>
                <th style="width: 90px;">Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                for (book bk : books) {
            %>
            <tr>
                <td><%= bk.getBookid() %></td>
                <td><%= bk.getTitle() %></td>
                <td><%= bk.getAuthor() %></td>
                <td><%= bk.getPublisher() %></td>
                <td><%= bk.getCategory() %></td>
                <td><%= bk.getEdition() %></td>
                <td><%= bk.getLanguage() %></td>
                <td><%= bk.getDescription() %></td>
                <td>
                    <%
                        String img = bk.getImage();
                        if (img != null && !img.trim().isEmpty()) {
                    %>
                        <img src="<%= img %>" alt="Book" width="60">
                    <%
                        } else { out.print("-"); }
                    %>
                </td>
                <td><%= bk.getPrice() %></td>
                <td>
                    <form method="post" action="DeleteBookServlet"
                          onsubmit="return confirm('Are you sure you want to delete this book?');">
                        <input type="hidden" name="bookid" value="<%= bk.getBookid() %>"/>
                        <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                    </form>
                </td>
            </tr>
            <%
                } // end for
            %>
        </tbody>
    </table>

    <%
        } // end else has books
    %>
</div>

<!-- SweetAlert notification -->
<%
    String status = request.getParameter("status");
    if(status != null){
%>
<script>
    document.addEventListener("DOMContentLoaded", function(){
        <% if("deleted".equals(status)) { %>
            Swal.fire({
                icon: 'success',
                title: 'Book Deleted!',
                text: 'The selected book has been removed successfully.'
            });
        <% } else if("error".equals(status)) { %>
            Swal.fire({
                icon: 'error',
                title: 'Action Failed!',
                text: 'Something went wrong. Please try again.'
            });
        <% } else if("loaded".equals(status)) { %>
            Swal.fire({
                icon: 'info',
                title: 'Books Loaded',
                text: 'The book list has been refreshed.'
            });
        <% } %>
    });
</script>
<%
    }
%>

</body>
</html>
