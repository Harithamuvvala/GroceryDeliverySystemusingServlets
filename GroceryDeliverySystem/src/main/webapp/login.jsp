<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | Grocery Delivery System</title>

<style>
    body{
        font-family: Arial, sans-serif;
        /*background:#e8f5e9;*/
        margin:0;
         background-image: url("https://images.unsplash.com/photo-1604719312566-8912e9227c6a?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
    }

    .login-box{
        width:400px;
        margin:120px auto;
        background:#ffffff;
        padding:30px;
        border-radius:10px;
        box-shadow:0 0 10px rgba(0,0,0,0.2);
    }

    h2{
        text-align:center;
        color:#2e7d32;
        margin-bottom:20px;
    }

    input{
        width:100%;
        padding:10px;
        margin:10px 0;
        font-size:16px;
    }

    button{
        width:100%;
        padding:10px;
        background:#2e7d32;
        color:white;
        border:none;
        font-size:18px;
        cursor:pointer;
    }

    button:hover{
        background:#1b5e20;
    }

    .error{
        color:red;
        text-align:center;
        margin-top:10px;
        font-weight:bold;
    }

    .info{
        text-align:center;
        margin-top:15px;
        font-size:14px;
    }
</style>
</head>

<body>

<div class="login-box">
    <h2>Grocery Delivery Login</h2>

    <!-- LOGIN FORM -->
    <form action="login" method="post">
        <input type="email" name="email" placeholder="Enter Email" required>
        <input type="password" name="password" placeholder="Enter Password" required>

        <button type="submit">Login</button>
    </form>

    <!-- ERROR MESSAGE -->
    <%
        String status = (String) request.getAttribute("status");
        if(status != null){
    %>
        <div class="error"><%= status %></div>
    <%
        }
    %>

    
</div>

</body>
</html>