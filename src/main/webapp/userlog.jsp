<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Login</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #6dd5fa, #2980b9);
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    form {
        background: #fff;
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        width: 350px;
        text-align: center;
    }

    h2 {
        margin-bottom: 20px;
        color: #333;
    }

    .input-group {
        position: relative;
        margin-bottom: 20px;
    }

    .input-group input {
        width: 100%;
        padding: 12px 10px;
        border: 1px solid #ccc;
        border-radius: 8px;
        outline: none;
        font-size: 16px;
    }

    .input-group label {
        position: absolute;
        left: 12px;
        top: 12px;
        color: #888;
        pointer-events: none;
        transition: 0.3s;
    }

    .input-group input:focus + label,
    .input-group input:not(:placeholder-shown) + label {
        top: -8px;
        left: 10px;
        font-size: 12px;
        background: #fff;
        padding: 0 5px;
        color: #2980b9;
    }

    button {
        width: 100%;
        padding: 12px;
        border: none;
        border-radius: 8px;
        background: #2980b9;
        color: white;
        font-size: 16px;
        cursor: pointer;
        transition: background 0.3s;
    }

    button:hover {
        background: #1f5a7a;
    }
</style>
<script>
    // Show popup notification from servlet (if message attribute exists)
    window.onload = function() {
        <% String msg = (String) request.getAttribute("message"); 
           if (msg != null) { %>
               alert("<%= msg %>");
        <% } %>
    }
</script>
</head>
<body>
    <form method="post" action="userlog">
        <h2>User Login</h2>
        <div class="input-group">
            <input type="text" id="exampleInputEmail1" name="username" placeholder=" " required>
            <label for="exampleInputEmail1">Username</label>
        </div>
        <div class="input-group">
            <input type="password" id="exampleInputPassword1" name="password" placeholder=" " required>
            <label for="exampleInputPassword1">Password</label>
        </div>
        <button type="submit">Login</button>
        <hr>
         <button type="button" onclick="window.location.href='signup.jsp'">sign up</button>
         
      
    </form>
    
</body>
</html>
