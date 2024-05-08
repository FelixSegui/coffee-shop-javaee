<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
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
<%@ page import="java.util.Map" %>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Coffee Order</title>
<style>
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

	<header>
		<nav>
			<h1>Coffee Order</h1>
			<a href="#checkout">Checkout</a> <a href="#info">About</a>
		</nav>
	</header>
	<main>
		<h2>New Coffee Order</h2>
		<table>
			<thead>
				<tr>
					<th>Product</th>
					<th>Description</th>
					<th>Price</th>
					<th>Action</th>
				</tr>
			</thead>
			<tbody>
				<%
				List<Product> products = (List<Product>) request.getAttribute("products");
				if (products != null) {
					for (Product product : products) {
				%>
				<tr>
					<td><%=product.getProductName()%></td>
					<td><%=product.getProductInfo()%></td>
					<td><%=product.getProductPrice()%> kr</td>
					<td>
						<form action="TippingSystemServlet" method="GET">
							<input type="hidden" name="action" value="add"> <input
								type="hidden" name="productId"
								value="<%=product.getProductID()%>"> <input
								type="number" name="quantity" value="1" min="1"
								style="width: 50px;">
							<button type="submit">Add to Cart</button>
						</form>
					</td>
				</tr>
				<%
				}
				}
				%>
			</tbody>
		</table>
		<h2>Your Cart</h2>
		<%
		Cart cart = (Cart) request.getSession().getAttribute("cart");
		if (cart != null && cart.getProductsInCart().size() > 0) {
		%>
		<table>
			<tr>
				<th>Product</th>
				<th>Quantity</th>
				<th>Total</th>
			</tr>
			<%
			for (Map.Entry<Product, Integer> entry : cart.getProductsInCart().entrySet()) {
				Product product = entry.getKey();
				Integer quantity = entry.getValue();
			%>
			<tr>
				<td><%=product.getProductName()%></td>
				<td><%=quantity%></td>
				<td><%=product.getProductPrice() * quantity%></td>
			</tr>
			<%
			}
			%>
		</table>
		<%
		} else {
		%>
		<p>Your cart is empty.</p>
		<%
		}
		%>
	</main>

</body>
</html>
