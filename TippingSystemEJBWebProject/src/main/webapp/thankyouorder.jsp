<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.util.List"%>
<%@ page import="ics.ejb.tippingSystem.Order"%>
<%@ page import="ics.ejb.tippingSystem.Reseller"%>
<%@ page import="ics.ejb.tippingSystem.Farm"%>
<%@ page import="ics.ejb.tippingSystem.Customer"%>
<%@ page import="ics.ejb.tippingSystem.Product"%>
<%@ page import="ics.ejb.tippingSystem.Cart"%>
<%@ page import="ics.ejb.tippingSystem.OrderProduct"%>
<%@ page import="ics.eao.tippingSystem.ResellerEAOImpl"%>
<%@ page import="ics.eao.tippingSystem.CustomerEAOImpl"%>
<%@ page import="ics.eao.tippingSystem.ProductEAOImpl"%>
<%@ page import="ics.eao.tippingSystem.ResellerEAOLocal"%>
<%@ page import="ics.eao.tippingSystem.CustomerEAOLocal"%>
<%@ page import="ics.eao.tippingSystem.ProductEAOLocal"%>
<%@ page import="ics.ejb.tippingSystem.facade.Facade"%>
<%@ page import="ics.ejb.tippingSystem.facade.FacadeLocal"%>
<%@ page import="ics.ejb.tippingSystem.TippingSystemServlet"%>
<%@ page import="java.util.Map"%>
<%@ page import="java.util.Set" %>



<!DOCTYPE html>
<html>
<head>

<link rel="stylesheet" type="text/css" href="css/footer.css">
<link rel="stylesheet" type="text/css" href="css/header.css">
<meta charset="ISO-8859-1">
<title>Coffee Order</title>
<style>
.thankyou {
	text-align: center;
}

body {
	font-family: 'Arial', sans-serif;
	background-color: #f4f4f9;
	margin: 0;
	padding: 20px;
	color: #333;
}

.container {
	display: flex;
	flex-direction: row;
	align-items: flex-start;
	justify-content: space-between;
}

.receipt {
	background: white;
	padding: 20px;
	box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
	border-radius: 8px;
	margin: 10px auto;
	width: 60%;
}

table {
	width: 100%;
	border-collapse: collapse;
}

th, td {
	padding: 8px;
	text-align: left;
	border-bottom: 1px solid #ddd;
}

th {
	background-color: #0077b6;
	color: white;
}
</style>
</head>
<body>
<header>
     <jsp:include page="header.jsp" />

    </header>
	<div class="receipt">
	
	<h2>Order Details:</h2>
    <table>
        <tr>
            <th>Product</th>
            <th>Quantity</th>
            <th>Price</th>
        </tr>
        <%
       Order order = (Order) request.getSession().getAttribute("currentOrder");
    if (order != null) {
    	Set<OrderProduct> orderProducts = order.getOrderProducts();
            for (OrderProduct orderProduct : orderProducts) {
                Product product = orderProduct.getProduct();
                int quantity = orderProduct.getQuantity();
                double price = product.getProductPrice() * quantity;
        %>
        <tr>
            <td><%= product.getProductName() %></td>
            <td><%= quantity %></td>
            <td><%= price %> kr</td>
        </tr>
        
         <% 
                }
            
            }
        %>
    </table>
     <h2>Tip Amount: <%= request.getSession().getAttribute("tipAmount") %> kr</h2>
        <h2>Total: <%= request.getSession().getAttribute("totalCost") %> kr</h2>
   
		<div class="thankyou">		

			<h2>Thank you for your order! Your order ${orderId} will be
				ready soon.</h2>
</div>
    </div>
			<footer>
				<jsp:include page="footer.jsp" />
			</footer>
			</body>
</html>