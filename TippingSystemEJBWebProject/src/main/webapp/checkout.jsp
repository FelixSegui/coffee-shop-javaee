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
<link rel="stylesheet" type="text/css" href="css/footer.css">
<meta charset="ISO-8859-1">
<title>Coffee Order</title>
<style>
body {
    font-family: 'Arial', sans-serif;
    background-color: #f4f4f9;
    margin: 0;
    padding: 20px;
    color: #333;
}

header h1 {
    margin: 50px;    
    flex-grow: 1;    
}

nav {
    display: flex;
    gap: 10px;
}

nav a {
    color: #fff;
    text-decoration: none;
    padding: 5px 10px;
    background-color: #0077b6;
    border-radius: 4px;
    font-size: 14px;
}

.container {
        display: flex;
    flex-direction: column;
    align-items: flex-start;
}

.product-list, .cart, .order-history {
    background: white;
    padding: 20px;
    box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    border-radius: 8px;
    margin: 10px 0;
    width: 100%;
}

.product-list {
    margin-top: 60px; /* Add some top margin to avoid overlap */
}

.cart {
    position: fixed;
    top: 30px;
    left: 20px;
    width: 300px;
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

input[type=number], input[type=submit] {
    padding: 8px;
    margin-top: 5px;
    border-radius: 4px;
    border: 1px solid #ccc;
}

input[type=submit] {
    background-color: #00b4d8;
    color: white;
    cursor: pointer;
    border: none;
}

input[type=submit]:hover {
    background-color: #0077b6;
}

form {
    display: flex;
    justify-content: flex-start;
    align-items: center;
}

form input[type=number] {
    width: 60px;
    margin-right: 10px;
}

.tip-section, .total-section {
    position: relative; 
    top: 90px; 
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
 <div style="text-align: center; margin-top: 20px;">
    <a href="http://localhost:8080/TippingSystemEJBWebProject/TippingSystemServlet">
        <img src="${pageContext.request.contextPath}/images/ISprojektLoggaSysa14.png" alt="Logo" style="max-width: 250px;">
    </a>
</div>

<div class="cart" style="width: max-content;">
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
                    <input type="hidden" name="action" value="decrement">
                    <input type="hidden" name="productId" value="<%= entry.getKey().getProductId() %>">
                    <input type="hidden" name="currentPage" value="checkout.jsp">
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
                <form method="POST" action="thankyouorder.jsp">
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
        <input type="hidden" name="currentPage" value="checkout.jsp">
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

<footer>
    <jsp:include page="footer.jsp" />
</footer>
</body>
</html>