$(document).ready(function() {
    getLocation();


    $("#resellersBtn").click(function(event) {
        event.preventDefault(); 
        console.log("Resellers button clicked"); 
        
        $('<input>').attr({
            type: 'hidden',
            id: 'action',
            name: 'action',
            value: 'resellers'
        }).appendTo('#productForm');
        
        $('<input>').attr({
			            type: 'hidden',
			            id: 'currentPage',
			            name: 'currentPage',
			            value: 'resellers.jsp'
			            }).appendTo('#productForm');
        
        $('#productForm').submit();
    });

    
    $("#productsBtn").click(function(event) {
        event.preventDefault(); 
        console.log("Products button clicked");

        $('<input>').attr({
            type: 'hidden',
            id: 'action',
            name: 'action',
            value: 'products'
        }).appendTo('#resellerForm');
        
        $('<input>').attr({
			            type: 'hidden',
			            id: 'currentPage',
			            name: 'currentPage',
			            value: 'crud.jsp'
			            }).appendTo('#resellerForm');
        
        $('#resellerForm').submit();
    });


    $("#findProductBtn").click(function(event) {
        event.preventDefault(); 
        var strValue = $("#productId").val();
        if (strValue != "") {
            $.ajax({
                method: "GET",
                url: "http://localhost:8080/TippingSystemEJBWebProject/RestServlet/" +strValue,
                success: ajaxFindProductReturnSuccess,
                error: ajaxFindProductReturnError
            });
        }
    });


    $("#findResellerBtn").click(function(event) {
        event.preventDefault(); 
        var strValue = $("#resellerId").val();
        if (strValue != "") {
            $.ajax({
                method: "GET",
                url: "http://localhost:8080/TippingSystemEJBWebProject/RestServlet/" +strValue,
                success: ajaxFindResellerReturnSuccess,
                error: ajaxFindResellerReturnError
            });
        }
    });

    function ajaxFindProductReturnSuccess(result, status, xhr) {
        console.log("Product found: ", result);
        
        if(Array.isArray(result)) {
			result = result[0];
		}
		if (result) {
		$("#productId").val(result.id || '');
        $("#productName").val(result.name || '');
        $("#productPrice").val(result.price	|| '');
		}else{
			alert("Product not found");
        }
    }

    function ajaxFindProductReturnError(result, status, xhr) {
        alert("Error in finding product");
        console.log("Ajax-find product: " + status, result);
    }

    function ajaxFindResellerReturnSuccess(result, status, xhr) {
        console.log("Reseller found: ", result);
        if(Array.isArray(result)) {
			result = result[0];
		}
		if (result) {
        	$("#resellerId").val(result.id);
        	$("#name").val(result.name);
        	$("#address").val(result.address);
    }else {
		alert("Reseller not found");
	}
	}

    function ajaxFindResellerReturnError(result, status, xhr) {
        alert("Error in finding reseller");
        console.log("Ajax-find reseller: " + status);
    }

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
        parseJsonFile(position);
    }

    function parseJsonFile(position) {
        var lat = position.coords.latitude;
        var long = position.coords.longitude;
        $.ajax({
            method: "GET",
            url: "https://api.openweathermap.org/data/2.5/weather?lat=" + lat + "&lon=" + long + "&units=metric&APPID=YOUR_OPENWEATHERMAP_API_KEY",
            error: ajaxWeatherReturnError,
            success: ajaxWeatherReturnSuccess
        });
    }

    function ajaxWeatherReturnSuccess(result, status, xhr) {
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

    function ajaxWeatherReturnError(result, status, xhr) {
        alert("Error in OpenWeatherMap Ajax");
        console.log("Ajax-find weather: " + status);
    }
});


