<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Login | Grocery Delivery System</title>

<style>
/* 🌄 BACKGROUND */
body{
    margin:0;
    height:100vh;
    font-family: Arial, sans-serif;
    background-image: url("https://images.unsplash.com/photo-1604719312566-8912e9227c6a?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D");
    background-size: cover;
    background-position: center;
    display:flex;
    align-items:center;
    justify-content:center;
}

/* 🔳 LOGIN BOX */
.login-box{
    width:380px;
    background:#ffffff;
    padding:30px;
    border-radius:12px;
    box-shadow:0 0 20px rgba(0,0,0,0.35);
}

/* TITLE */
.login-box h2{
    text-align:center;
    color:#2e7d32;
    margin-bottom:25px;
}

/* INPUTS */
.login-box input{
    width:100%;
    padding:12px;
    margin:10px 0;
    font-size:15px;
    border:1px solid #ccc;
    border-radius:6px;
}

/* BUTTON */
.login-box button{
    width:100%;
    padding:12px;
    background:#2e7d32;
    color:white;
    border:none;
    font-size:16px;
    border-radius:6px;
    cursor:pointer;
}

.login-box button:hover{
    background:#1b5e20;
}

/* LINKS */
.links{
    text-align:center;
    margin-top:15px;
}

.links a{
    text-decoration:none;
    color:#2e7d32;
    font-weight:bold;
}

.links a:hover{
    text-decoration:underline;
}
</style>
</head>

<body>

<div class="login-box">
    <h2>User Login</h2>

    <form action="userLogin" method="post">
        <input type="email" name="email" placeholder="Email" required>
        <input type="password" name="password" placeholder="Password" required>

        <button type="submit">Login</button>
    </form>

    <div class="links">
        <p>New User?
            <a href="userRegister.jsp">Register Here</a>
        </p>
        <p>
            <a href="adminlogin.jsp">Admin Login</a>
        </p>
    </div>
</div>

</body>
</html>
