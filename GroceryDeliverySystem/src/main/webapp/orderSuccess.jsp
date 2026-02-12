<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Placed</title>

<style>
/* 🌄 BACKGROUND IMAGE */
body{
    margin:0;
    font-family: Arial, sans-serif;
    background-image: url("https://images.unsplash.com/photo-1604719312566-8912e9227c6a?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
}

/* 🎉 SUCCESS BOX */
.success-box{
    width:450px;
    margin:150px auto;
    background:#ffffff;
    padding:30px;
    border-radius:12px;
    text-align:center;
    box-shadow:0 0 20px rgba(0,0,0,0.4);
}

.success-box h2{
    color:#2e7d32;
    margin-bottom:20px;
}

/* LINKS AS BUTTONS */
.success-box a{
    display:block;
    margin:12px auto;
    padding:10px;
    width:70%;
    background:#2e7d32;
    color:white;
    text-decoration:none;
    border-radius:6px;
    font-weight:bold;
}

.success-box a:hover{
    background:#1b5e20;
}
</style>
</head>

<body>

<div class="success-box">
    <h2>🎉 Order Placed Successfully!</h2>

    

    <a href="${pageContext.request.contextPath}/userOrders">
        View My Orders
    </a>

    <a href="${pageContext.request.contextPath}/userProducts">
        Continue Shopping
    </a>
</div>

</body>
</html>
