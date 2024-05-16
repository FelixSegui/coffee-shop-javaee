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
<script>
function validateQuantity(input) {
    if (input.value > 10) {
        input.setCustomValidity('You can only order up to 10 coffees at a time.');
    } else {
        input.setCustomValidity(''); // Clear the message if the value is valid
    }
    input.reportValidity(); // Optionally, trigger the validation message immediately
}
</script>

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

header h1 {
    margin: 50px;	
    flex-grow: 1;    
}

nav {
    display: flex;
    gap: 20px;
    margin-left: 830px;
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
    right: 50px;  /* Adjust this value to find the right balance */
    width: 500px;
    padding: 10px;
    background-color: #fff;
    border-radius: 5px;
    box-shadow: 0 4px 8px rgba(0,0,0,0.15);
    overflow: auto;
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
        <div style="margin: 0 auto; width: max-content;">
        <img src="${pageContext.request.contextPath}/images/ISprojektLoggaSysa14.png" alt="Logo" style="display: block; width: 220px; height: auto;">
    </div>
    
<nav>
    <a href="TippingSystemServlet?destination=info">About</a>
    <a href="TippingSystemServlet?destination=orderHistory">Order History</a>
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

$("#weather").text(result.weather[0].main);
$("#degree").text(result.main.temp+" \u2103");
}//ajaxWeatherReturn_Success
function ajaxWeatherReturn_Error(result, status, xhr) {
alert("Error i OpenWeaterMap Ajax");
console.log("Ajax-find movie: "+status);
}
}//ParseJsonFile
</script>
