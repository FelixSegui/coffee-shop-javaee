<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="ics.ejb.tippingSystem.OrderProduct"%>
    <%@ page import="ics.ejb.tippingSystem.Order"%>	
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Coffee Order</title>
</head>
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

body h3 {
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
<body>
<title>Coffee Order</title>
<header>
 
 <div style="margin: 0 auto; width: max-content;">
       <a href="TippingSystemServlet">
        <img src="${pageContext.request.contextPath}/images/ISprojektLoggaSysa14.png" alt="Logo" style="display: block; width: 220px; height: auto;">
   </a>
   </div>
		
		<nav>
			<a href="about.jsp">About</a>
			 <a href="TippingSystemServlet?destination=orderHistory">Order History</a>
		</nav>
	</header>
	<br>
	<br>
<h2>Thank you for your order!</h2>
<%
String orderId = request.getParameter("orderId");
		if (orderId != null) {
            orderId = (String) session.getAttribute("orderId");
            }
%>
<h3>Your order <%= orderId %> will be ready for you soon</h3>




</body>
</html>