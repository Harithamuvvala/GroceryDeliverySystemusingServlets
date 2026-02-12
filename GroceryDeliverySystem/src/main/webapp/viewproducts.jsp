<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<title>All Grocery Products</title>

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

/* PAGE HEADING 
h2{
    text-align:center;
    color:#2e7d32;
    margin:30px 0;
}*/

h2{
    text-align: center;
    color: white;          /* 👈 white color */
    margin: 30px 0;
    text-shadow: 2px 2px 4px rgba(0,0,0,0.6); /* optional: better visibility */
}

/* TABLE */
table{
    width:85%;
    margin:auto;
    border-collapse:collapse;
    background:white;
    box-shadow:0 0 15px rgba(0,0,0,0.3);
}

th,td{
    border:1px solid #999;
    padding:12px;
    text-align:center;
}

th{
    background:#81c784;
}

tr:nth-child(even){
    background:#f9fbe7;
}
</style>
</head>

<body>

<!-- 🔗 NAVIGATION BAR -->
<div class="nav">
    <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
    <a href="${pageContext.request.contextPath}/addproduct.jsp">Add Product</a>
    <a href="${pageContext.request.contextPath}/adminOrders">View Orders</a>
    <a href="${pageContext.request.contextPath}/logout">Logout</a>
</div>

<h2>All Grocery Products</h2>

<table>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Category</th>
    <th>Price (₹)</th>
    <th>Quantity</th>
</tr>

<c:forEach var="p" items="${products}">
<tr>
    <td>${p.id}</td>
    <td>${p.name}</td>
    <td>${p.category}</td>
    <td>${p.price}</td>
    <td>${p.quantity}</td>
</tr>
</c:forEach>

<c:if test="${empty products}">
<tr>
    <td colspan="5">No products available</td>
</tr>
</c:if>

</table>

</body>
</html>
