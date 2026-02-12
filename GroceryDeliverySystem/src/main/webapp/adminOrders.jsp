<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Admin Orders</title>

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

/* PAGE TITLE */
h2{
    text-align:center;
    color:white;
    margin:30px 0;
    text-shadow:2px 2px 4px rgba(0,0,0,0.6);
}

/* TABLE CONTAINER (CENTER) */
.table-box{
    width:85%;
    margin:40px auto;
}

/* TABLE */
table{
    width:100%;
    border-collapse:collapse;
    background: rgba(255,255,255,0.95);
    box-shadow:0 0 15px rgba(0,0,0,0.3);
}

th, td{
    border:1px solid #999;
    padding:10px;
    text-align:center;
}

th{
    background:#81c784;
}

/* FORM INSIDE TABLE */
form{
    margin:0;
}

select, button{
    padding:5px;
}
</style>
</head>

<body>

<!-- 🔗 NAVIGATION BAR -->
<div class="nav">
    <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
    <a href="${pageContext.request.contextPath}/viewAllProducts">View Products</a>
    <a href="${pageContext.request.contextPath}/addproduct.jsp">Add Product</a>
    <a href="${pageContext.request.contextPath}/logout">Logout</a>
</div>

<h2>All Orders (Admin)</h2>

<div class="table-box">
<table>
<tr>
    <th>Order ID</th>
    <th>User</th>
    <th>Total</th>
    <th>Status</th>
    <th>Action</th>
</tr>

<%
List<String[]> orders =
    (List<String[]>) request.getAttribute("orders");

if (orders != null && !orders.isEmpty()) {
    for (String[] o : orders) {
%>
<tr>
    <td><%= o[0] %></td>
    <td><%= o[1] %></td>
    <td>Rs. <%= o[2] %></td>
    <td><%= o[3] %></td>
    <td>
        <form action="${pageContext.request.contextPath}/updateOrderStatus" method="post">
            <input type="hidden" name="orderId" value="<%= o[0] %>">

            <select name="status">
                <option value="PLACED">PLACED</option>
                <option value="SHIPPED">SHIPPED</option>
                <option value="DELIVERED">DELIVERED</option>
                <option value="CANCELLED">CANCELLED</option>
            </select>

            <button type="submit">Update</button>
        </form>
    </td>
</tr>
<%
    }
} else {
%>
<tr>
    <td colspan="5">No orders found</td>
</tr>
<%
}
%>

</table>
</div>

</body>
</html>
