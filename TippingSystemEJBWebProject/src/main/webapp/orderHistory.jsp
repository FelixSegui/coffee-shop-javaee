<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="ics.ejb.tippingSystem.Order"%>
<%@ page import="ics.ejb.tippingSystem.OrderProduct"%>
<%@ page import="ics.ejb.tippingSystem.Farm"%>
<!DOCTYPE html>
<html>
<head>

<link rel="stylesheet" type="text/css" href="css/style.css">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
<meta charset="UTF-8">
<title>Coffee Order History</title>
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
	gap: 10px;
	justify-content: center;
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
	margin-top: 10px;
	position: left;
}

.order-history, .farm-tips {
	background: white;
	padding: 20px;
	box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
	border-radius: 8px;
	margin: 10px 0;
	width: 100%;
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

.select-container {
    max-width: 300px; /* Anpassa bredden efter ditt innehåll */
    margin: 20px auto;
    position: relative;
}

select#orderType {
    width: 100%;
    padding: 10px;
    border: 2px solid #0077b6; /* Blå kantlinje */
    border-radius: 5px;
    background-color: #f4f4f9; /* Ljus bakgrund */
    color: #333;
    font-size: 16px;
    cursor: pointer;
}

select#orderType:hover {
    background-color: #e2e2f2; /* Ljusare bakgrund vid hover */
}

select#orderType:focus {
    outline: none;
    border-color: #0056b3; /* Mörkare blå vid fokus */
}

/* För att snygga till <option>-elementen ytterligare */
option {
    padding: 10px;
}

</style>
</head>
<body>
	<header>
		
		 <div style="margin: 0 auto; width: max-content;">
       <a href="TippingSystemServlet">
        <img src="${pageContext.request.contextPath}/images/ISprojektLoggaSysa14.png" alt="Logo" style="display: block; width: 220px; height: auto;">
   </a>
    </div>
		<nav>
<<<<<<< HEAD
			<a href="about.jsp">About</a> <a
				href="TippingSystemServlet?destination=orderHistory">Order
				History</a>
=======
			<a href="about.jsp">About</a> 
				
>>>>>>> 64108aa36f8d7338e0e64ead8e7bafef83243e83
		</nav>
		
   
	</header>
<main class="container">
<%
    // Initialize 'orderType' from request parameter or set it to "all" by default
    String orderType = request.getParameter("orderType");
    if (orderType == null) {
        orderType = "all";
    }
%>

    <header>
        <h1>Coffee Order History</h1>
        <nav>
            <a href="about.jsp">About</a> <a href="TippingSystemServlet?destination=orderHistory">Order History</a>
        </nav>
    </header>
    <main class="container">
        <div class="select-container">
            <select id="orderType" onchange="window.location.href='TippingSystemServlet?destination=orderHistory&orderType=' + this.value;">
                <option value="all" <%= "all".equals(orderType) ? "selected" : "" %>>All Orders</option>
                <option value="untipped" <%= "untipped".equals(orderType) ? "selected" : "" %>>Untipped Orders</option>
                <option value="tipped" <%= "tipped".equals(orderType) ? "selected" : "" %>>Tipped Orders</option>
            </select>
        </div>
        <div class="order-history">
            <h2><%= "tipped".equals(orderType) ? "Tipped Orders" : "untipped".equals(orderType) ? "Untipped Orders" : "All Orders" %></h2>
            <table>
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Total</th>
                        <th>Products</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<Order> orders = (List<Order>) request.getAttribute("customerOrders");
                    if (orders != null) {
                        for (Order order : orders) {
                            String tipForm = "";
                            if (order.getTipAmount() <= 0) {
                                tipForm = "<form action=\"TippingSystemServlet\" method=\"POST\">" +
                                          "<input type=\"hidden\" name=\"action\" value=\"addTip\">" +
                                          "<input type=\"hidden\" name=\"orderId\" value=\"" + order.getOrderId() + "\">" +
                                          "<input type=\"number\" name=\"tipAmount\" placeholder=\"Enter tip amount\" min=\"0\" step=\"any\">" +
                                          "<input type=\"submit\" value=\"Add Tip\"></form>";
                            }

                            String rowStyle = order.getTipAmount() > 0 ? "tipped-order" : "";
                            %>
                            <tr class="<%=rowStyle%>">
                                <td><%=order.getOrderId()%></td>
                                <td><%=String.format("%.2f", order.getTotalCost())%> kr</td>
                                <td>
                                    <ul>
                                        <% for (OrderProduct op : order.getOrderProducts()) { %>
                                        <li><%=op.getProduct().getProductName()%> - Quantity: <%=op.getQuantity()%>,
                                            Price: <%=String.format("%.2f", op.getProduct().getProductPrice())%> kr</li>
                                        <% } %>
                                    </ul>
                                </td>
                                <td><%= order.getTipAmount() > 0 ? String.format("%.2f", order.getTipAmount()) + " kr - Tipped" : tipForm %></td>
                            </tr>
                            <%
                        }
                    }
                    %>
                </tbody>
            </table>
        </div>
        <div class="farm-tips">
            <h2>Total Tips per Farm</h2>
            <table>
                <thead>
                    <tr>
                        <th>Farm Name</th>
                        <th>Total Tips</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<Farm> farms = (List<Farm>) request.getAttribute("farms");
                    if (farms != null && !farms.isEmpty()) {
                        for (Farm farm : farms) {
                            %>
                            <tr>
                                <td><%=farm.getFarmName()%></td>
                                <td><%=String.format("%.2f", farm.getTotalTip())%> kr</td>
                            </tr>
                            <%
                        }
                    } else {
                        %>
                        <tr>
                            <td colspan="2">No farm data available.</td>
                        </tr>
                        <%
                    }
                    %>
                </tbody>
            </table>
        </div>
    </main>
    <div class="toast"></div>
</body>
</html>
