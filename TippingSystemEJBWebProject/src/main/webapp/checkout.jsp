<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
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
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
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
button {
    padding: 5px 10px;
    background-color: #00b4d8;
    color: white;
    border-radius: 4px;
    border: none;
    cursor: pointer;
    font-size: 14px; /* Adjust the font size as needed */
}

button:hover {
    background-color: #0077b6; /* Darker blue on hover */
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

.modal {
    display: none; /* Hidden by default */
    position: fixed; /* Stay in place */
    z-index: 1; /* Sit on top */
    left: 0;
    top: 0;
    width: 100%; /* Full width */
    height: 100%; /* Full height */
    overflow: auto; /* Enable scroll if needed */
    background-color: rgb(0,0,0); /* Fallback color */
    background-color: rgba(0,0,0,0.4); /* Black w/ opacity */
}

.modal-content {
    background-color: #fefefe;
    margin: 15% auto; /* 15% from the top and centered */
    padding: 20px;
    border: 1px solid #888;
    width: 30%; /* Could be more or less, depending on screen size */
}

.close {
    color: #aaa;
    float: right;
    font-size: 28px;
    font-weight: bold;
}

.close:hover,
.close:focus {
    color: black;
    text-decoration: none;
    cursor: pointer;
}
</style>
<script>
function openModal() {
    // F�rst skapa ordern
    var xhr = new XMLHttpRequest();
    xhr.open('POST', 'TippingSystemServlet', true);
    xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
    xhr.onreadystatechange = function() {
        if (xhr.readyState == 4 && xhr.status == 200) {
            // N�r ordern har skapats, �ppna modalen
            document.getElementById('myModal').style.display = 'block';
        }
    };
    xhr.send('action=executeOrder');
}

function closeModal() {
    document.getElementById('myModal').style.display = 'none';
}

function submitTip() {
    var tipAmount = document.getElementById('tipAmount').value;
    var xhr = new XMLHttpRequest();
    xhr.open('POST', 'TippingSystemServlet', true);
    xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
    xhr.onreadystatechange = function() {
        if (xhr.readyState == 4 && xhr.status == 200) {
            closeModal();
            window.location.href = 'thankyou.jsp'; // Redirect to a thank you page
        }
    };
    xhr.send('action=finalizeOrder&tipAmount=' + tipAmount);
}
</script>
</head>
<body>
<div style="text-align: center; margin-top: 20px;">
    <a href="TippingSystemServlet">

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
                <button type="button" onclick="openModal()">Execute Order</button>

            </td> 
        </tr> 
    </table>
</div>

<!-- Modal for adding tip -->
<div id="myModal" class="modal">
    <div class="modal-content">
        <span class="close" onclick="closeModal()">&times;</span>
        <h2>Add Tip to Your Order</h2>
        <input type="number" id="tipAmount" placeholder="Enter tip amount" min="0" step="any" style="width: 100%;">
        <button onclick="submitTip()">Add Tip and Confirm Order</button>
    </div>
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