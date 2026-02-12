<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>
<style>
/*body{font-family:Arial;background:#f1f8e9;margin:0;}*/
body{
    font-family: Arial, sans-serif;
    margin:0;

    /* 🌄 BACKGROUND IMAGE */
   background-image: url("https://images.unsplash.com/photo-1604719312566-8912e9227c6a?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
}
h2{
    text-align:center;
    color:white;
    margin:30px 0;
    text-shadow:2px 2px 4px rgba(0,0,0,0.6);
}

.nav{background:#2e7d32;padding:15px;text-align:center;}
.nav a{color:white;margin:0 15px;text-decoration:none;font-weight:bold;}
/*h2{text-align:center;color:#2e7d32;margin:30px;}*/
table{width:85%;margin:auto;border-collapse:collapse;background:white;}
th,td{border:1px solid #999;padding:10px;text-align:center;}
th{background:#81c784;}
</style>
</head>

<body>

<div class="nav">
    
    <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
    
    <a href="addproduct.jsp">Add Product</a>
    <a href="viewAllProducts">View Products</a>
     <a href="${pageContext.request.contextPath}/adminOrders">
    View Orders
</a>
    <a href="logout">Logout</a>
    
    
</div>

<h2>Available Grocery Products</h2>

<table>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Category</th>
    <th>Price</th>
    <th>Quantity</th>
    <th>Action</th>
</tr>

<c:forEach var="p" items="${products}">
<tr>
    <td>${p.id}</td>
    <td>${p.name}</td>
    <td>${p.category}</td>
    <td>${p.price}</td>
    <td>${p.quantity}</td>
    <td>
    <a href="${pageContext.request.contextPath}/editproduct?id=${p.id}">
        Edit
    </a>
    |
    <a href="${pageContext.request.contextPath}/deleteProduct?id=${p.id}"
       onclick="return confirm('Are you sure you want to delete this product?')">
        Delete
    </a>
</td>
    
</tr>
</c:forEach>

<c:if test="${empty products}">
<tr>
    <td colspan="6">No products available</td>
</tr>
</c:if>

</table>
</body>
</html>
