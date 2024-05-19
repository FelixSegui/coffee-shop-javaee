<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="css/footer.css">
<link rel="stylesheet" type="text/css" href="css/header.css">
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

body h2 {
	text-align: center;
}

nav {
	display: flex;
	gap: 20px;
	justify-content: center;
	width: 100%;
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
</style>
<meta charset="ISO-8859-1">

</head>
<body>
<title>Coffee Order</title>
<header>

     <jsp:include page="header.jsp" />

	</header>
	<br>
	<br>
<h2>Thank you for your tip!</h2>
<footer>
        <jsp:include page="footer.jsp" />
    </footer>
</body>

</html>