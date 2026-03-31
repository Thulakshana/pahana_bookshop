<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Book</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<style>
    body {
        background-color: #f4f6f9;
        font-family: Arial, sans-serif;
    }
    .container {
        margin-top: 40px;
        max-width: 700px;
    }
    .card {
        border-radius: 15px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }
    .btn-custom {
        border-radius: 10px;
        width: 120px;
    }
</style>
</head>
<body>

<div class="container">
    <div class="card p-4">
        <h2 class="text-center mb-4">Add New Book</h2>
        <form id="bookForm" method="post" action="addbook">
            
            <div class="mb-3">
                <label for="bookid" class="form-label">Book ID</label>
                <input type="number" class="form-control" id="bookid" name="bookid" required>
            </div>

            <div class="mb-3">
                <label for="title" class="form-label">Book Title</label>
                <input type="text" class="form-control" id="title" name="title" required>
            </div>

            <div class="mb-3">
                <label for="author" class="form-label">Author</label>
                <input type="text" class="form-control" id="author" name="author" required>
            </div>

            <div class="mb-3">
                <label for="publisher" class="form-label">Publisher</label>
                <input type="text" class="form-control" id="publisher" name="publisher" required>
            </div>

            <div class="mb-3">
                <label for="category" class="form-label">Category</label>
                <input type="text" class="form-control" id="category" name="category" required>
            </div>

            <div class="mb-3">
                <label for="edition" class="form-label">Edition</label>
                <input type="text" class="form-control" id="edition" name="edition" required>
            </div>

            <div class="mb-3">
                <label for="language" class="form-label">Language</label>
                <input type="text" class="form-control" id="language" name="language" required>
            </div>

            <div class="mb-3">
                <label for="description" class="form-label">Description</label>
                <textarea class="form-control" id="description" name="description" rows="3"></textarea>
            </div>

           <div class="mb-3">
        <label for="image" class="form-label">Upload Book Image</label>
        <input type="file" class="form-control" id="image" name="image" accept="image/*" >
    </div>

            <div class="mb-3">
                <label for="price" class="form-label">Price</label>
                <input type="number" class="form-control" id="price" name="price" required>
            </div>

            <div class="text-center">
                <button type="submit" class="btn btn-primary btn-custom">Save</button>
                <button type="reset" class="btn btn-secondary btn-custom">Clear</button>
            </div>

        </form>
    </div>
</div>

<script>
    // Show success popup on form submit
    document.getElementById("bookForm").addEventListener("submit", function(event){
        event.preventDefault(); // Stop default submission first

        // Show popup
        Swal.fire({
            title: 'Book Added!',
            text: 'The book details were submitted successfully.',
            icon: 'success',
            confirmButtonText: 'OK'
        }).then((result) => {
            // Submit form after popup
            if(result.isConfirmed){
                document.getElementById("bookForm").submit();
            }
        });
    });
</script>

</body>
</html>
