$(document).ready(function() {
    getLocation();
    
    $("#FindBtn").click( function() {
 var strValue = $("#id").val();
 if (strValue != "") {
 $.ajax({
 method: "GET",
url: "http://localhost:8080/RestServerTippingSystemProject/RestServlet/"+strValue,
 error: ajaxFindReturnError,
 success: ajaxFindReturnSuccess
})
function ajaxFindReturnSuccess(result, status, xhr) {
ParseJsonFileTippingSystem(result);
}
function ajaxFindReturnError(result, status, xhr) {
alert("Error");
console.log("Ajax-find movie: "+status);
}
 }
})//btnclick
$("#AddBtn").click( function() {
	var strId = $("#id").val();
	var strName = $("#name").val();
	var strPrice = $("#price").val();
	
	var obj = {id: strId, name: strName, price: strPrice};
	var jsonString = JSON.stringify(obj);
	
	if (strId != "") {
		$.ajax({
			method: "POST",
			url: "http://localhost:8080/RestServerTippingSystemProject/RestServlet",
			data: jsonString,
			dataType: 'json',
			error: ajaxAddReturnError,
			success: ajaxAddReturnSuccess
		})
		function ajaxAddReturnSuccess(result, status, xhr) {
			clearFields();
			$("#name").attr("placeholder", "Product Added");
		}
		function ajaxAddReturnError(result, status, xhr) {
			alert("Error");
			console.log("Ajax-find product: " + status);
		}
	}
	})//btnclick
	$("#UpdateBtn").click( function() {
		var strId = $("#id").val();
		var strName = $("#name").val();
		var strPrice = $("#price").val();

		var obj = { id: strId, name: strName, price: strPrice };
		var jsonString = JSON.stringify(obj);

		if (strId != "") {
			$.ajax({
				method: "PUT",
				url: "http://localhost:8080/RestServerTippingSystemProject/RestServlet"+strId,
				data: jsonString,
				dataType: 'json',
				error: ajaxUpdateReturnError,
				success: ajaxUpdateReturnSuccess
			})
			function ajaxUpdateReturnSuccess(result, status, xhr) {
				clearFields();
				$("#name").attr("placeholder", "Product Updated");
			}
			function ajaxUpdateReturnError(result, status, xhr) {
				alert("Error");
				console.log("Ajax-find product: " + status);
			}
		}
	})//btnclick
$("#DeleteBtn").click( function() {
	var strValue = $("#id").val();
	if (strValue != "") {
		$.ajax({
			method: "DELETE",
			url: "http://localhost:8080/RestServerTippingSystemProject/RestServlet/"+strValue,
			error: ajaxDelReturnError,
			success: ajaxDelReturnSuccess
			})
			function ajaxDelReturnSuccess(result, status, xhr) {
				clearFields();
				$("#name").attr("placeholder", "Product Deleted" );
				}
			function ajaxDelReturnError(result, status, xhr) {
				alert("Error");
				console.log("Ajax-find product: " + status);
			}
		} 
	})//btnclick
});//End ready function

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
    //alert("lat: " + lat + " long: " + long);
    ParseJsonFile(position);
}

function ParseJsonFile(position) {
    var lat = position.coords.latitude;
    var long = position.coords.longitude;
    $.ajax({
        method: "GET",
        url: "https://api.openweathermap.org/data/2.5/weather?lat=" + lat + "&lon=" + long + "&units=metric&APPID=YOUR_OPENWEATHERMAP_API_KEY",
        error: ajaxWeatherReturn_Error,
        success: ajaxWeatherReturn_Success
    });
}

function ajaxWeatherReturn_Success(result, status, xhr) {
    var sunrise = result.sys.sunrise;
    var sunset = result.sys.sunset;
    var sunriseDate = new Date(sunrise * 1000);
    var timeStrSunrise = sunriseDate.toLocaleTimeString("sv-SE");
    var sunsetDate = new Date(sunset * 1000);
    var timeStrSunset = sunsetDate.toLocaleTimeString("sv-SE");
    var city = result.name;
    $("#city").text(city);
    $("#sunrise").text("Sunrise: " + timeStrSunrise);
    $("#sunset").text("Sunset: " + timeStrSunset);
    $("#weather").text(result.weather[0].main);
    $("#degree").text(result.main.temp + " \u2103");
}

function ajaxWeatherReturn_Error(result, status, xhr) {
    alert("Error in OpenWeatherMap Ajax");
    console.log("Ajax-find movie: " + status);
}
function ParseJsonFileTippingSystem(result) {
	$("#id").val(result.id);
	$("#name").val(result.name);
	$("#price").val(result.price);
}
function clearFields() {
	$("#id").val("");
	$("#name").val("");
	$("#price").val("");
}