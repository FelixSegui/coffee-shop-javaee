<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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

<!DOCTYPE html>
<html>
<head>
<script>
function validateQuantity(input) {
    if (input.value > 10) {
        input.setCustomValidity('You can only order up to 10 coffees at a time.');
    } else {
        input.setCustomValidity(''); // Clear the message if the value is valid
    }
    input.reportValidity(); // Optionally, trigger the validation message immediately
}

function toggleCart() {
    var cartContent = document.getElementById('cartContent');
    if (cartContent.style.display === 'none' || cartContent.style.display === '') {
        cartContent.style.display = 'block';
    } else {
        cartContent.style.display = 'none';
    }
}
</script>

<link rel="stylesheet" type="text/css" href="css/RestClientWeatherCss.css">
<link rel="stylesheet" type="text/css" href="css/footer.css">
<link rel="stylesheet" type="text/css" href="css/header.css">
<link rel="stylesheet" type="text/css" href="css/index.css">
<script src="${pageContext.request.contextPath}webapp/js/RestClientWeather.js"></script>
<meta name="viewport" content="width=device-width, initial-scale=1">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<meta charset="UTF-8">
<title>Coffee Order</title>

</head>
<body>
<header>
    <div class="logo">
        <a href="TippingSystemServlet">
            <img src="${pageContext.request.contextPath}/images/ISprojektLoggaSysa14.png" alt="Logo" style="max-width: 250px;">
        </a>
    </div>
    <div class="cart-icon" onclick="toggleCart()">
        <i class="fa fa-shopping-cart"></i>
        <span class="badge">0</span> <!-- This will be dynamically updated -->
    </div>
    <div id="cartContent" class="cart-content">
        <h2>Your Cart</h2>
        <table>
            <thead>
                <tr>
                    <th>Product</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                Cart cart = (Cart) session.getAttribute("cart");
                int itemCount = 0;
                if (cart != null && !cart.getProductsInCart().isEmpty()) {
                    for (Map.Entry<Product, Integer> entry : cart.getProductsInCart().entrySet()) {
                        itemCount += entry.getValue();
                %>
                <tr>
                    <td><%=entry.getKey().getProductName()%></td>
                    <td><%=entry.getValue()%></td>
                    <td><%=entry.getKey().getProductPrice() * entry.getValue()%> kr</td>
                    <td>
                        <form method="POST" action="TippingSystemServlet">
                            <input type="hidden" name="action" value="decrement">
                            <input type="hidden" name="productId" value="<%=entry.getKey().getProductId()%>">
                            <input type="submit" value="Remove">
                        </form>
                    </td>
                </tr>
                <%
                    }
                %>
                <tr>
                    <td></td>
                    <td>Total:</td>
                    <td><%=cart.getTotalCost()%> kr</td>
                </tr>
<tr>
    <td colspan="4" style="text-align:right;">
        <form method="POST" action="checkout.jsp" style="display:inline;">
            <input type="submit" value="Proceed to checkout">
        </form>
        <form method="POST" action="TippingSystemServlet" style="display:inline;">
            <input type="hidden" name="action" value="clearCart">
            <input type="submit" value="Clear Cart">
        </form>
    </td>
</tr>
                <%
                } else {
                %>
                <tr>
                    <td colspan="4" style="text-align:center;">Your cart is empty.</td>
                </tr>
                <%
                }
                %>
            </tbody>
        </table>
    </div>
</header>
<nav>
    <a href="about.jsp">About</a>
    <a href="TippingSystemServlet?destination=orderHistory">Order History</a>
</nav>
<aside>
    <table id="asideTable">
        <tr>
            <td><span id="degree"></span></td>
            <td><span id="weather"></span></td>
        </tr>
    </table>
</aside>
<main class="container">
    <div class="product-list">
        <h2>New Coffee Order</h2>
        <table>
            <thead>
                <tr>
                    <th>Product</th>
                    <th>Description</th>
                    <th>Price</th>
                    <th>Quantity</th>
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
                        <form method="POST" action="TippingSystemServlet" onsubmit="return this.checkValidity();">
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="productId" value="<%=product.getProductId()%>">
                            <input type="number" name="quantity" value="1" min="1" max="10" oninput="validateQuantity(this)" style="width: 50px;" required>
                            <input type="submit" value="Add to Cart">
                        </form>
                    </td>
                </tr>
                <%
                    }
                }
                %>
            </tbody>
        </table>
    </div>
    <div class="top-selling-products">
        <h2>Top Sellers</h2>
        <ul>
            <%
            List<Product> topSellingProducts = (List<Product>) request.getAttribute("topSellingProducts");
            if (topSellingProducts != null) {
                for (Product product : topSellingProducts) {
                    int quantitySold = 0;
                    for (OrderProduct op : product.getOrderProducts()) {
                        quantitySold += op.getQuantity();
                    }
            %>
            <li><%= product.getProductName() %> - <%= quantitySold %> sold</li>
            <%
                }
            }
            %>
        </ul>
    </div>
</main>
<footer>
    <jsp:include page="footer.jsp" />
</footer>
<script>
$(document).ready(function(){
    getLocation();

    // Update cart item count
    $('.badge').text(<%= itemCount %>);
});

function getLocation() {
    if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition(showPosition);
    } else {
        alert("Geolocation is not supported by this browser.");
    }
}

function showPosition(position) {
    var lat = position.coords.latitude;
    var long = position.coords.longitude;
    ParseJsonFile(position);
}

function ParseJsonFile(position) {
    var lat = position.coords.latitude;
    var long = position.coords.longitude;
    $.ajax({
        method: "GET",
        url: "https://api.openweathermap.org/data/2.5/weather?lat=" + lat + "&lon=" + long + "&units=metric" + "&APPID=YOUR_OPENWEATHERMAP_API_KEY",
        error: ajaxWeatherReturn_Error,
        success: ajaxWeatherReturn_Success
    });
}

function ajaxWeatherReturn_Success(result, status, xhr) {
    $("#weather").text(result.weather[0].main);
    $("#degree").text(result.main.temp + " \u2103");
}

function ajaxWeatherReturn_Error(result, status, xhr) {
    alert("Error in OpenWeatherMap Ajax");
    console.log("Ajax-find movie: " + status);
}
</script>
</body>
</html>
