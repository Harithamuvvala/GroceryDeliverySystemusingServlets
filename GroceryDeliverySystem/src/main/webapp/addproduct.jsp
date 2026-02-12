<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Product | Grocery System</title>

<style>
body{
    margin:0;
    font-family: Arial, sans-serif;

    /* 🌄 BACKGROUND IMAGE */
   background-image: url("https://images.unsplash.com/photo-1604719312566-8912e9227c6a?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
}

/* NAVBAR */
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

/* FORM BOX */
.box{
    width:420px;
    margin:120px auto;
    background:#ffffff;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 15px rgba(0,0,0,0.3);
}

h2{
    text-align:center;
    color:#2e7d32;
}

input, button{
    width:100%;
    padding:10px;
    margin:10px 0;
    font-size:16px;
}

button{
    background:#2e7d32;
    color:white;
    border:none;
    cursor:pointer;
}

button:hover{
    background:#1b5e20;
}
</style>
</head>

<body>

<!-- 🔗 NAVIGATION BAR -->
<div class="nav">
    <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
    <a href="${pageContext.request.contextPath}/viewAllProducts">View Products</a>
    <a href="${pageContext.request.contextPath}/adminOrders">View Orders</a>
    <a href="${pageContext.request.contextPath}/logout">Logout</a>
</div>

<!-- 📦 ADD PRODUCT FORM -->
<div class="box">
    <h2>Add Grocery Product</h2>

    <form action="${pageContext.request.contextPath}/addProduct" method="post">
        <input type="text" name="name" placeholder="Product Name" required>
        <input type="text" name="category" placeholder="Category" required>
        <input type="number" name="price" placeholder="Price" required>
        <input type="number" name="quantity" placeholder="Quantity" required>

        <button type="submit">Add Product</button>
    </form>
</div>

</body>
</html>
