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
/* Continue using the main styles from the ordering page */
.tip-section, .total-section {
    background: white;
    padding: 20px;
    margin-top: 20px;
    box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    border-radius: 8px;
}

.tip-section form, .total-section strong {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin: 10px 0;
}

.tip-section input[type=number] {
    flex-grow: 1;
    margin-right: 10px;
}

.total-section {
    font-size: 1.2em;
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
                            <tr>
        
                        <td colspan="4" style="text-align:right;">
                            <form method="POST" action="TippingSystemServlet">
                                <input type="hidden" name="action" value="executeOrder">
                                <input type="submit" value="Execute Order">
                            </form>
                        </td>
                    </tr>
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
