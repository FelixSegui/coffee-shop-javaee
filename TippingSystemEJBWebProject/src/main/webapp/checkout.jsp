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
<link rel="stylesheet" type="text/css" href="css/header.css">
<link rel="stylesheet" type="text/css" href="css/checkout.css">
<meta charset="ISO-8859-1">
<title>Coffee Order</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">


</head>
<body>

<header>
    <jsp:include page="header.jsp" />
</header>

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
    </table>
</div>

<!-- Modal for adding tip -->
<div id="myModal" class="modal">
    <div class="modal-content">
        <span class="close" onclick="closeModal()">&times;</span>
        <h2>Add Tip to Your Order</h2>
        <input type="text" id="tipAmount" placeholder="Enter tip amount" style="width: 100%;" oninput="validateTipInput(this)" onkeypress="restrictInput(event)" onkeydown="restrictBackspace(event)">
        <div style="display: flex; justify-content: space-between; margin-top: 10px;">
            <button onclick="submitTip()">Add Tip and Confirm Order</button>
            <button onclick="noTip()">No Tip and Confirm Order</button>
        </div>
    </div>
</div>

<script>
function restrictInput(event) {
    const keyCode = event.which || event.keyCode;

    // Allow only numeric keys and one decimal point
    if (keyCode < 48 || keyCode > 57) {
        if (keyCode !== 46 || event.target.value.includes('.')) {
            event.preventDefault();
        }
    }
}

function restrictBackspace(event) {
    const keyCode = event.which || event.keyCode;
    
    // Allow backspace and delete keys
    if (keyCode === 8 || keyCode === 46) {
        return;
    }

    // Prevent input from being negative
    if (event.target.value.startsWith('-')) {
        event.preventDefault();
    }
}

function validateTipInput(input) {
    // Remove any non-digit characters except the decimal point
    const sanitizedValue = input.value.replace(/[^0-9.]/g, '');
    
    // Prevent entering multiple decimal points
    if ((sanitizedValue.match(/\./g) || []).length > 1) {
        input.setCustomValidity('Invalid input. Multiple decimal points are not allowed.');
    } else {
        // Clear custom validity if the input is valid
        input.setCustomValidity('');
    }

    // Remove leading zeros unless it is "0." for decimal input
    if (sanitizedValue.length > 1 && sanitizedValue[0] === '0' && sanitizedValue[1] !== '.') {
        input.value = sanitizedValue.substring(1);
    } else {
        input.value = sanitizedValue;
    }

    // Trigger the validation message immediately
    input.reportValidity();
}

function openModal() {
    var xhr = new XMLHttpRequest();
    xhr.open('POST', 'TippingSystemServlet', true);
    xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
    xhr.onreadystatechange = function() {
        if (xhr.readyState == 4 && xhr.status == 200) {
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
            window.location.href = 'thankyouorder.jsp';
        }
    };
    xhr.send('action=finalizeOrder&tipAmount=' + tipAmount);
}

function noTip() {
    var xhr = new XMLHttpRequest();
    xhr.open('POST', 'TippingSystemServlet', true);
    xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
    xhr.onreadystatechange = function() {
        if (xhr.readyState == 4 && xhr.status == 200) {
            closeModal();
            window.location.href = 'thankyouorder.jsp';
        }
    };
    xhr.send('action=finalizeOrder&tipAmount=0');
}
</script>

<div class="total-section">
    <strong>Total: <%= cart.getTotalCost() %> kr</strong>
    <button type="button" onclick="openModal()">Execute Order</button>
</div>

<footer>
    <jsp:include page="footer.jsp" />
</footer>
</body>
</html>
