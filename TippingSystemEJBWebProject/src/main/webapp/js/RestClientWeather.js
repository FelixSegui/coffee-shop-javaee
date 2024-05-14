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
