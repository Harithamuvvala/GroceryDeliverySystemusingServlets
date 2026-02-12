<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Available Products</title>

<style>
/* 🌄 BACKGROUND */
body{
    margin:0;
    font-family: Arial, sans-serif;
    background-image: url("https://images.unsplash.com/photo-1604719312566-8912e9227c6a?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
}

/* 🔝 NAV BAR */
.navbar{
    background:#2e7d32;
    padding:15px;
    text-align:center;
}

.navbar a{
    color:white;
    margin:0 18px;
    text-decoration:none;
    font-weight:bold;
    font-size:16px;
}

.navbar a:hover{
    text-decoration:underline;
}

/* 🔳 MAIN BOX */
.container{
    width:75%;
    margin:60px auto;
    background:white;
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

/* TABLE */
table{
    width:100%;
    border-collapse:collapse;
}

th, td{
    border:1px solid #666;
    padding:14px;
    text-align:center;
    font-size:16px;
}

th{
    background:#2e7d32;
    color:white;
}

tr:nth-child(even){
    background:#f4f8f4;
}

tr:hover{
    background:#e8f5e9;
}

/* ADD TO CART BUTTON */
td a{
    background:#2e7d32;
    color:white;
    padding:8px 18px;
    border-radius:5px;
    text-decoration:none;
    font-weight:bold;
}

td a:hover{
    background:#1b5e20;
}

/* VIEW CART BUTTON */
.view-cart{
    text-align:center;
    margin-top:30px;
}

.view-cart a{
    background:#388e3c;
    color:white;
    padding:12px 30px;
    border-radius:6px;
    text-decoration:none;
    font-weight:bold;
}

.view-cart a:hover{
    background:#1b5e20;
}
</style>
</head>

<body>

<!-- 🔝 NAVIGATION BAR -->
<div class="navbar">
    <a href="${pageContext.request.contextPath}/userOrders">My Orders</a>
    <a href="${pageContext.request.contextPath}/viewCart">View Cart</a>
    <a href="${pageContext.request.contextPath}/logout">Logout</a>
</div>

<div class="container">

    <h2>Available Products</h2>

    <table>
        <tr>
            <th>Name</th>
            <th>Price (Rs.)</th>
            <th>Action</th>
        </tr>

        <c:forEach var="p" items="${products}">
            <tr>
                <td>${p.name}</td>
                <td>${p.price}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/addToCart?id=${p.id}">
                        Add to Cart
                    </a>
                </td>
            </tr>
        </c:forEach>

        <c:if test="${empty products}">
            <tr>
                <td colspan="3">No products available</td>
            </tr>
        </c:if>
    </table>

    <div class="view-cart">
        <a href="${pageContext.request.contextPath}/viewCart">Go to Cart</a>
    </div>

</div>

</body>
</html>
