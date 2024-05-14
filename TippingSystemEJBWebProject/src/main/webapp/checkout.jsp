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

    

    .tip-section {
        /* Display the tip section as a block element */
        display: flex;
        flex-direction: column;
        /* Add some margin to separate it from the cart */
        margin-top: 20px; /* Adjust as needed */
    }

    .total-section {
        /* Ensure the total section takes up the full width */
        width: 100%;
        /* Display the total section as a block element */
        display: block;
        /* Add some margin to separate it from the cart and tip section */
        margin-top: 20px; /* Adjust as needed */
        /* Make the total text bold */
        font-weight: bold;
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
            <th>Action</th>
        </tr>
        <% 
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart != null) {
            for (Map.Entry<Product, Integer> entry : cart.getProductsInCart().entrySet()) {
        %>
        <tr>
            <td><%= entry.getKey().getProductName() %></td>
            <td><%= entry.getValue() %></td>
            <td><%= entry.getKey().getProductPrice() * entry.getValue() %> kr</td>
            <td>
                <form method="POST" action="TippingSystemServlet">
                    <input type="hidden" name="action" value="remove"> 
                    <input type="hidden" name="productId" value="<%= entry.getKey().getProductId() %>"> 
                    <input type="submit" value="Remove from cart">
                </form>
            </td>
        </tr>
        <% 
            }
        }
        %>
    </table>
</div>

<div class="tip-section">
    <form method="POST" action="TippingSystemServlet">
        <input type="hidden" name="action" value="addTip">
        <input type="number" name="tipAmount" placeholder="Enter tip amount" min="0" step="any">
        <input type="submit" value="Add Tip">
    </form>
</div>

<div class="total-section">
    <strong>Total: <%= cart.getTotalCost() %> kr</strong>
</div>

<form method="POST" action="TippingSystemServlet?action=checkout">
    <!-- Your form content goes here -->
</form>

</body>
</html>
