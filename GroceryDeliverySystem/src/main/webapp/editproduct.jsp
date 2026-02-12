<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Product</title>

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

/* 📦 FORM BOX */
.form-box{
    width:420px;
    margin:120px auto;
    background:#ffffff;
    padding:30px;
    border-radius:14px;
    box-shadow:0 0 25px rgba(0,0,0,0.4);
}

/* TITLE */
h2{
    text-align:center;
    color:#2e7d32;
    margin-bottom:25px;
}

/* INPUTS */
label{
    font-weight:bold;
    color:#333;
}

input{
    width:100%;
    padding:10px;
    margin:8px 0 18px 0;
    font-size:15px;
    border:1px solid #999;
    border-radius:6px;
}

/* BUTTON */
button{
    width:100%;
    padding:12px;
    background:#2e7d32;
    color:white;
    border:none;
    border-radius:6px;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
}

button:hover{
    background:#1b5e20;
}
</style>
</head>

<body>

<div class="form-box">

    <h2>Edit Product</h2>

    <form action="${pageContext.request.contextPath}/updateProduct" method="post">

        <input type="hidden" name="id" value="${product.id}">

        <label>Name</label>
        <input type="text" name="name" value="${product.name}" required>

        <label>Category</label>
        <input type="text" name="category" value="${product.category}" required>

        <label>Price</label>
        <input type="number" name="price" value="${product.price}" required>

        <label>Quantity</label>
        <input type="number" name="quantity" value="${product.quantity}" required>

        <button type="submit">Update Product</button>
    </form>

</div>

</body>
</html>
