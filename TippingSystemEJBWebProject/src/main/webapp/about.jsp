<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/RestClientWeatherCss.css">
    <link rel="stylesheet" type="text/css" href="css/header.css">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
    <meta charset="UTF-8">
    <title>About Us</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f4f4f9;
            margin: 0;
            padding: 20px;
            color: #333;
            display: flex;
            flex-direction: column; /* Ensures the header is at the top */
            align-items: center;
            min-height: 100vh;
        }

        .container {
            max-width: 800px;
            padding: 20px;
            background: white;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            border-radius: 8px;
            text-align: center;
            margin-top: 20px; /* Adds some space between header and content */
        }

        .container img {
            display: block;
            margin: 0 auto;
            width: 220px;
            height: auto;
        }

        h1 {
            text-align: center;
        }

        p {
            line-height: 1.6;
            text-align: left;
        }
    </style>
</head>
<body>
    <!-- Include the header.jsp here -->
    <jsp:include page="header.jsp" />

    <div class="container">
        <a href="http://localhost:8080/TippingSystemEJBWebProject/TippingSystemServlet">
        </a>
        <h1>About Us</h1>
        <p>Welcome to our Coffee Ordering System. Here at Coffee House, we are dedicated to providing the best coffee experience. Our system allows you to conveniently order your favorite coffee online.</p>
        <p>We source our coffee beans from the best farms around the world, ensuring that each cup of coffee you order is of the highest quality. Our team is passionate about coffee and committed to delivering excellent customer service.</p>
        <p>Thank you for choosing us for your coffee needs!</p>
    </div>
</body>
</html>
