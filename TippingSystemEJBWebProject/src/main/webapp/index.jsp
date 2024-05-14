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
<%@ page import="java.util.Map"%>

<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="css/RestClientWeatherCss.css">
<script src="${pageContext.request.contextPath}webapp/js/RestClientWeather.js"></script>
<meta name="viewport" content="width=device-width, initial-scale=1">
<script

src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js">
</script>
<meta charset="UTF-8">
<title>Coffee Order</title>
<style>
body {
    font-family: 'Arial', sans-serif;
    background-color: #f4f4f9;
    margin: 0;
    padding: 20px;
    color: #333;
}

header {
    background: #005f73;
    color: #fff;
    padding: 10px 20px;
    text-align: center;
}

nav a {
    color: #fff;
    text-decoration: none;
    margin: 0 10px;
}

.container {
    display: flex;
    flex-direction: column;
    align-items: flex-start;
    margin-top: 20px;
    position: relative;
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
    top: 20px;
    right: 20px;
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
  aside {
            margin-left: 20px; /* Adjust margin as needed */
            width: 300px; /* Adjust width as needed */
            position: fixed; /* Keep it fixed on the left side */
            top: 80px; /* Adjust top position to avoid overlapping with header */
        }

        #asideTable {
            width: 100%;
            border-collapse: collapse;
            background-color: white; /* Ensure background is white */
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            border-radius: 8px;
        }

        #asideTable th, #asideTable td {
            padding: 8px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        #asideTable th {
            background-color: #0077b6;
            color: white;
        }
</style>
</head>
<body>
    <header>
        <nav>
            <h1>Coffee Order</h1>
            <a href="#checkout">Checkout</a>
            <a href="#info">About</a>
        </nav>
    </header>
    <aside>
<table id="asideTable">
<tr>
<th><span id="city"></span></th>
<th><span></span></th>
<th><span></span></th>
<th><span id="ipNbr"></span></th>
</tr>
<tr>
<td><span id="degree"></span></td>
<td><span id="weather"></span></td>
<td><span></span></td>
<td><span></span></td>
</tr>
<tr>
<td colspan="4"><span id="sunrise"></span></td>
</tr>
<tr>
<td colspan="4"><span id="sunset"></span></td>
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
                            <form method="POST" action="TippingSystemServlet">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="productId" value="<%=product.getProductId()%>">
                                <input type="number" name="quantity" value="1" min="1" style="width: 50px;">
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
        <div class="order-history">
            <h2>Order History</h2>
            <table>
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Date</th>
                        <th>Total</th>
                        <th>Tip</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<Order> orders = (List<Order>) request.getAttribute("customerOrders");
                    if (orders != null) {
                        for (Order order : orders) {
                    %>
                    <tr>
                        <td><%= order.getOrderId() %></td>
                        <td><%= order.getTipAmount() %></td>
                        <td>
                            <form action="TippingSystemServlet" method="POST">
                                <input type="hidden" name="action" value="addTip">
                                <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">
                                <input type="number" name="tipAmount" placeholder="Enter tip amount" min="0" step="any">
                                <input type="submit" value="Add Tip">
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
        <div class="cart">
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
                    if (cart != null && !cart.getProductsInCart().isEmpty()) {
                        for (Map.Entry<Product, Integer> entry : cart.getProductsInCart().entrySet()) {
                    %>
                    <tr>
                        <td><%=entry.getKey().getProductName()%></td>
                        <td><%=entry.getValue()%></td>
                        <td><%=entry.getKey().getProductPrice() * entry.getValue()%> kr</td>
                        <td>
                            <form method="POST" action="TippingSystemServlet">
                                <input type="hidden" name="action" value="remove">
                                <input type="hidden" name="productId" value="<%=entry.getKey().getProductId()%>">
                                <input type="submit" value="Remove from cart">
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
                            <form method="POST" action="checkout.jsp">
                                <input type="hidden" name="action" value="executeOrder">
                                <input type="submit" value="Proceed to checkout">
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
    </main>
</body>
</html>
<script>
$(document).ready(function(){
getLocation();
});//End ready function
function getLocation() {
if (navigator.geolocation) {
navigator.geolocation.getCurrentPosition(showPosition);} else {
alert("Geolocation is not supported by this browser.");
}
}
function showPosition(position) {
var lat = position.coords.latitude;
var long = position.coords.longitude;
//alert("latx: " + lat + " long: " + long);
ParseJsonFile(position);
}
function ParseJsonFile(position) {
var lat = position.coords.latitude;
var long = position.coords.longitude;
//alert("lat: " + lat + " long: " + long);
$.ajax({
method: "GET",
url:
"https://api.openweathermap.org/data/2.5/weather?lat="+lat+"&lon="+long+"&units=metric"+ "&APPID=YOUR_OPENWEATHERMAP_API_KEY",
error: ajaxWeatherReturn_Error,
success: ajaxWeatherReturn_Success
})
function ajaxWeatherReturn_Success(result, status, xhr) {
var sunrise = result.sys.sunrise;
var sunset = result.sys.sunset;
var sunriseDate = new Date(sunrise*1000);
var timeStrSunrise = sunriseDate.toLocaleTimeString();
var sunsetDate = new Date(sunset*1000);
var timeStrSunset = sunsetDate.toLocaleTimeString();
var city = result.name;
$("#city").text(city);
$("#sunrise").text("Sunrise: "+timeStrSunrise);
$("#sunset").text("Sunset: "+timeStrSunset);
$("#weather").text(result.weather[0].main);
$("#degree").text(result.main.temp+" \u2103");
}//ajaxWeatherReturn_Success
function ajaxWeatherReturn_Error(result, status, xhr) {
alert("Error i OpenWeaterMap Ajax");
console.log("Ajax-find movie: "+status);
}
}//ParseJsonFile
</script>
