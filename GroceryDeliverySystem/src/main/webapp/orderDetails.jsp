<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Details</title>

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

/* 📦 MAIN BOX */
.details-box{
    width:60%;
    margin:80px auto;
    background:#ffffff;
    padding:30px;
    border-radius:12px;
    box-shadow:0 0 20px rgba(0,0,0,0.4);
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
    margin:auto;
}

th, td{
    border:1px solid #999;
    padding:10px;
    text-align:center;
}

th{
    background:#81c784;
}

/* LINKS */
.links{
    text-align:center;
    margin-top:25px;
}

.links a{
    display:inline-block;
    margin:8px;
    padding:10px 18px;
    background:#2e7d32;
    color:white;
    text-decoration:none;
    border-radius:6px;
    font-weight:bold;
}

.links a:hover{
    background:#1b5e20;
}
</style>
</head>

<body>

<div class="details-box">

<h2>Order Details (Order ID: ${orderId})</h2>

<table>
<tr>
    <th>Product</th>
    <th>Quantity</th>
    <th>Price</th>
</tr>

<%
List<String[]> items =
    (List<String[]>) request.getAttribute("items");

if (items != null && !items.isEmpty()) {
    for (String[] i : items) {
%>
<tr>
    <td><%= i[0] %></td>
    <td><%= i[1] %></td>
    <td>Rs. <%= i[2] %></td>
</tr>
<%
    }
} else {
%>
<tr>
    <td colspan="3">No items found</td>
</tr>
<%
}
%>

</table>

<div class="links">
    <div class="links">
    <a href="${pageContext.request.contextPath}/userOrders">Back to Orders</a>
    <a href="${pageContext.request.contextPath}/viewCart">View Cart</a>
    <a href="${pageContext.request.contextPath}/userProducts">Continue Shopping</a>
    <a href="${pageContext.request.contextPath}/logout">Logout</a>
</div>
    
</div>

</div>

</body>
</html>
