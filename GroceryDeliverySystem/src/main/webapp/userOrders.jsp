<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Orders</title>

<style>
body{
    margin:0;
    font-family: Arial, sans-serif;
    background-image: url("https://images.unsplash.com/photo-1604719312566-8912e9227c6a?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
}

.orders-box{
    width:80%;
    margin:80px auto;
    background:#ffffff;
    padding:30px;
    border-radius:12px;
    box-shadow:0 0 20px rgba(0,0,0,0.4);
}

h2{
    text-align:center;
    color:#2e7d32;
    margin-bottom:25px;
}

table{
    width:100%;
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

.action a{
    margin:0 6px;
    font-weight:bold;
    text-decoration:none;
}

.links{
    text-align:center;
    margin-top:25px;
}

.links a{
    display:inline-block;
    margin:10px;
    padding:10px 20px;
    background:#2e7d32;
    color:white;
    text-decoration:none;
    border-radius:6px;
}
</style>
</head>

<body>

<div class="orders-box">

<h2>My Orders</h2>

<table>
<tr>
    <th>Order ID</th>
    <th>Total</th>
    <th>Status</th>
    <th>Action</th>
</tr>

<c:choose>
<c:when test="${not empty orders}">
    <c:forEach var="o" items="${orders}">
        <tr>
            <td>${o.id}</td>
            <td>Rs. ${o.total}</td>
            <td>${o.status}</td>
            <td class="action">
                <a href="${pageContext.request.contextPath}/orderDetails?orderId=${o.id}">
                    View Details
                </a>
                |
                <c:if test="${o.status == 'PLACED'}">
                    <a href="${pageContext.request.contextPath}/cancelOrder?orderId=${o.id}"
                       onclick="return confirm('Are you sure you want to cancel this order?')">
                        Cancel
                    </a>
                </c:if>
            </td>
        </tr>
    </c:forEach>
</c:when>

<c:otherwise>
    <tr>
        <td colspan="4">No orders found</td>
    </tr>
</c:otherwise>
</c:choose>

</table>

<div class="links">
    <a href="${pageContext.request.contextPath}/userProducts">Back to Products</a>
    <a href="${pageContext.request.contextPath}/logout">Logout</a>
</div>

</div>
</body>
</html>
