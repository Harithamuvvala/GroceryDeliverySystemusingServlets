<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration | Grocery System</title>

<style>
/* 🌄 PAGE BACKGROUND */
body{
    margin:0;
    font-family: Arial, sans-serif;
    background-image: url("https://images.unsplash.com/photo-1604719312566-8912e9227c6a?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
}

/* 🔗 NAV BAR */
.nav{
    background: rgba(46,125,50,0.95);
    padding:15px;
    text-align:center;
}

.nav a{
    color:white;
    margin:0 15px;
    text-decoration:none;
    font-weight:bold;
}

.nav a:hover{
    text-decoration: underline;
}

/* 📦 FORM BOX */
.box{
    width:420px;
    margin:100px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 15px rgba(0,0,0,0.3);
}

h2{
    text-align:center;
    color:#2e7d32;
}

/* INPUTS */
input, textarea{
    width:100%;
    padding:10px;
    margin:8px 0;
    font-size:15px;
}

textarea{
    resize:none;
}

/* BUTTON */
button{
    width:100%;
    padding:10px;
    background:#2e7d32;
    color:white;
    border:none;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background:#1b5e20;
}

/* LINKS BELOW FORM */
.links{
    text-align:center;
    margin-top:15px;
}

.links a{
    color:#2e7d32;
    text-decoration:none;
    font-weight:bold;
}

.links a:hover{
    text-decoration: underline;
}
</style>
</head>

<body>

<!-- 🔗 TOP NAVIGATION -->


<!-- 🧾 REGISTRATION FORM -->
<div class="box">
    <h2>User Registration</h2>

    <form action="userRegister" method="post">
        <input type="text" name="name" placeholder="Full Name" required>
        <input type="email" name="email" placeholder="Email" required>
        <input type="password" name="password" placeholder="Password" required>
        <input type="text" name="mobile" placeholder="Mobile Number" required>
        <textarea name="address" placeholder="Address" required></textarea>

        <button type="submit">Register</button>
    </form>

    <div class="links">
        Already registered?
        <a href="userlogin.jsp">User Login</a>
        
        
    </div>
</div>

</body>
</html>
