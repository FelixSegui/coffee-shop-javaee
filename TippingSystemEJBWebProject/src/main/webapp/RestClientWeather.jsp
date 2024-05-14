<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="css/RestClientWeatherCss.css">
<script src="${pageContext.request.contextPath}webapp/js/RestClientWeather.js"></script>
<meta name="viewport" content="width=device-width, initial-scale=1">
<script

src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js">
</script>
<meta charset="ISO-8859-1">
<title>Rest Test</title>
</head>
<body>
<header>
<p>Simple RestClientTest</p>
</header>
<section id="row">
<nav>
<ul>
<li class="active"><a>menu1</a></li>
<li><a>menu2</a></li>
<li><a>menu3</a></li>
</ul>
</nav>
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
<section id="main">
<section id="content">
<article>
<fieldset id="PersonalFS">
<legend>Movie:</legend>
Id:<br>
<input type="text" name="id" id="id" value=""><br>
Title:<br>
<input type="text" name="title" id="title" value="">
<br>
Price:<br>
<input type="text" name="price" id="price" value="">
<br><br>
<input type="button" name="submitBtn" value="Find" id="FindBtn">
<input type="button" name="submitBtn" value="Add" id="AddBtn">
<input type="button" name="submitBtn" value="Delete" id="DeleteBtn">
<input type="button" name="submitBtn" value="Update" id="UpdateBtn">
</fieldset>
</article>
</section>
</section>
</section>
<footer>
<p>&copy; Informatik-Mats Svensson</p>
</footer>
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