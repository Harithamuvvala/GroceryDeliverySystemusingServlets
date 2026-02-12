<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Grocery Delivery System</title>

<style>
body{
    margin:0;
    font-family: Arial, sans-serif;
    height:100vh;
    background-image: url("https://images.unsplash.com/photo-1604719312566-8912e9227c6a?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D");
    
    background-size: cover;
    background-position: center;
}

.overlay{
    background: rgba(0,0,0,0.6);
    height:100%;
    display:flex;
    justify-content:center;
    align-items:center;
}

.box{
    background:white;
    padding:40px;
    border-radius:10px;
    text-align:center;
    width:400px;
}

h1{
    color:#2e7d32;
    margin-bottom:20px;
}

a{
    display:block;
    margin:15px 0;
    padding:12px;
    background:#2e7d32;
    color:white;
    text-decoration:none;
    font-size:18px;
    border-radius:5px;
}

a:hover{
    background:#1b5e20;
}
</style>
</head>

<body>

<div class="overlay">
    <div class="box">
        <h1>Welcome to<br>Grocery Delivery System</h1>

        <a href="login.jsp">Admin Login</a>
        <a href="userlogin.jsp">User Login</a>
        <a href="userregister.jsp">User Registration</a>
    </div>
</div>

</body>
</html>
