<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List"%>
<%@ page import="ics.ejb.tippingSystem.Order"%>
<%@ page import="ics.ejb.tippingSystem.Reseller"%>
<%@ page import="ics.ejb.tippingSystem.Farm"%>
<%@ page import="ics.ejb.tippingSystem.Customer"%>
<%@ page import="ics.ejb.tippingSystem.Product"%>
<%@ page import="ics.ejb.tippingSystem.Cart"%>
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


<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Coffee Order</title>
<style>
body {
	display: flex;
	justify-content: space-between;
}

.container {
	display: flex;
	width: 100%;
}

.product-list, .cart {
	flex: 1;
	padding: 10px;
	box-sizing: border-box;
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


</style>
</head>
<body>

<div class="cart">
			<h2>Your Cart</h2>
			<table>
				<tr>
					<th>Product</th>
					<th>Quantity</th>
					<th>Subtotal</th>
				</tr>
				<%
				Cart cart = (Cart) session.getAttribute("cart");
				if (cart != null) {
					for (Map.Entry<Product, Integer> entry : cart.getProductsInCart().entrySet()) {
				%>
				<tr>
					<td><%=entry.getKey().getProductName()%></td>
					<td><%=entry.getValue()%></td>
					<td><%=entry.getKey().getProductPrice() * entry.getValue()%> kr</td>
					<td><form method="POST" action="TippingSystemServlet">
							<input type="hidden" name="action" value="remove"> 
							<input type="hidden" name="productId" value="<%=entry.getKey().getProductID()%>"> 
							<input type="submit" value="Remove from cart">
						</form></td>
				</tr>
				
				<%
				
				}
					
				}
				%>
			
				<tr>
					<td></td>
					<td>Total:</td>
					<td><%=cart.getTotalCost()%> kr</td>
					</table>

			
			
			<form method="POST" action="TippingSystemServlet?action=checkout">
   
    <label for="tip">Add Tip:</label>
   <input type="radio" id="tip-10" name="tip" value="10">
    <label for="tip-10">10%</label>
    <input type="radio" id="tip-20" name="tip" value="20">
    <label for="tip-20">20%</label>
    <input type="radio" id="tip-none" name="tip" value="0" checked>
    <label for="tip-none">No Tip</label>

</form>
</div>
</body>
</html>