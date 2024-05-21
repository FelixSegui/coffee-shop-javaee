<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta charset="ISO-8859-1">
    <link rel="stylesheet" type="text/css" href="css/TippingSystem.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="js/tippingSystem.js"></script>
    <title>Product Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
            margin: 0;
            padding: 0;
        }

        header {
            background-color: #343a40;
            color: white;
            padding: 15px;
            text-align: center;
        }

        nav ul {
            list-style-type: none;
            padding: 0;
            margin: 0;
            background-color: #343a40;
            overflow: hidden;
        }

        nav ul li {
            float: left;
        }

        nav ul li a {
            display: block;
            color: white;
            text-align: center;
            padding: 14px 20px;
            text-decoration: none;
        }

        nav ul li a:hover {
            background-color: #495057;
        }

        nav ul li.active a {
            background-color: #007bff;
        }

        .container {
            display: flex;
            flex-wrap: wrap;
            margin: 20px;
        }

        aside {
            flex: 1;
            min-width: 250px;
            margin-right: 20px;
        }

        aside .card {
            background-color: white;
            border: 1px solid #dee2e6;
            border-radius: 5px;
            padding: 15px;
            margin-bottom: 20px;
        }

        section#main {
            flex: 2;
            min-width: 300px;
        }

        .card {
            background-color: white;
            border: 1px solid #dee2e6;
            border-radius: 5px;
            padding: 15px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
        }

        .form-group input {
            width: 100%;
            padding: 8px;
            border: 1px solid #ced4da;
            border-radius: 4px;
        }

        .form-group input[type="button"] {
            width: auto;
            background-color: #007bff;
            color: white;
            border: none;
            cursor: pointer;
            margin-right: 10px;
        }

        .form-group input[type="button"]:hover {
            background-color: #0056b3;
        }

        footer {
            background-color: #343a40;
            color: white;
            text-align: center;
            padding: 10px;
            position: fixed;
            width: 100%;
            bottom: 0;
        }
    </style>
</head>
<body>
    <header>
        <p>Coffee Shop Rest Client</p>
    </header>
    <div class="container">
        <aside>
            <div class="card">
                <h3>Weather Information</h3>
                <p id="city"></p>
                <p id="degree"></p>
                <p id="weather"></p>
                <p id="sunrise"></p>
                <p id="sunset"></p>
            </div>
        </aside>
        <section id="main">
            <section id="content">
                <article>
                    <div class="card">
                        <h3>Manage Products</h3>
                        <form id="productForm" method="post" action="reseller.jsp">
                            <div class="form-group">
                                <label for="productId">Product ID:</label>
                                <input type="text" id="productId" name="productId">
                            </div>
                            <div class="form-group">
                                <label for="productName">Name:</label>
                                <input type="text" id="productName" name="productName">
                            </div>
                            <div class="form-group">
                                <label for="productPrice">Price:</label>
                                <input type="text" id="productPrice" name="productPrice">
                            </div>

                            <div class="form-group">
                                <input type="button" value="Find Product" id="findProductBtn">
                                <input type="button" value="Resellers" id="resellersBtn">
                            </div>
                        </form>
                    </div>
                </article>
            </section>
        </section>
    </div>
    <footer>
        <p>&copy; Coffee House Inc.. 2024 All rights reserved.</p>
    </footer>
</body>
</html>

