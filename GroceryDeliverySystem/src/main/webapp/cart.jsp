<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Cart</title>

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

/* 🧾 CART BOX */
.cart-box{
    width:75%;
    margin:80px auto;
    background:#ffffff;
    padding:30px;
    border-radius:12px;
    box-shadow:0 0 20px rgba(0,0,0,0.4);
}

/* TABLE */
table{
    width:100%;
    margin:auto;
    border-collapse:collapse;
}

th, td{
    border:1px solid #999;
    padding:10px;
    text-align:center;
}

th{
    background:#81c784;
}

/* ACTION LINKS */
.action a{
    margin:0 6px;
    font-weight:bold;
    text-decoration:none;
}

.action a:hover{
    text-decoration:underline;
}

/* TOTAL */
.total{
    text-align:center;
    font-size:18px;
    font-weight:bold;
    margin-top:20px;
}

/* BUTTON LINKS */
.buttons{
    text-align:center;
    margin-top:25px;
}

.buttons a{
    display:inline-block;
    margin:10px;
    padding:10px 20px;
    background:#2e7d32;
    color:white;
    text-decoration:none;
    border-radius:6px;
    font-weight:bold;
}

.buttons a:hover{
    background:#1b5e20;
}
</style>
</head>

<body>

<!-- ✅ BOX START -->
<div class="cart-box">

<h2 align="center">Your Cart</h2>

<table>
<tr>
    <th>Product</th>
    <th>Price</th>
    <th>Qty</th>
    <th>Action</th>
</tr>

<c:choose>
<c:when test="${not empty cartItems}">
    <c:forEach var="p" items="${cartItems}">
        <tr>
            <td>${p.name}</td>
            <td>Rs. ${p.price}</td>
            <td>${p.quantity}</td>
            <td class="action">
                <a href="${pageContext.request.contextPath}/updateCart?action=inc&id=${p.id}">+</a>
                <a href="${pageContext.request.contextPath}/updateCart?action=dec&id=${p.id}">-</a>
                <a href="${pageContext.request.contextPath}/removeFromCart?id=${p.id}">Remove</a>
            </td>
        </tr>
    </c:forEach>
</c:when>

<c:otherwise>
    <tr>
        <td colspan="4">Cart is empty</td>
    </tr>
</c:otherwise>
</c:choose>

</table>

<div class="total">
    Total Amount: Rs. ${total}
</div>

<div class="buttons">
    <a href="${pageContext.request.contextPath}/userProducts">Back To cart</a>
    <a href="${pageContext.request.contextPath}/checkout">Proceed to Checkout</a>
</div>

</div>
<!-- ✅ BOX END -->

</body>
</html>
