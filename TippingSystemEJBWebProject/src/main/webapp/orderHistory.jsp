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
    <link rel="stylesheet" type="text/css" href="css/footer.css">
    <link rel="stylesheet" type="text/css" href="css/header.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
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
            flex-direction: row;
            align-items: flex-start;
            justify-content: space-between;
        }
        .order-history {
            flex: 3;
            background: white;
            padding: 20px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            margin: 10px;
            width: 70%;
        }
        .farm-tips {
            flex: 1;
            background: white;
            padding: 10px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            margin: 10px;
            height: fit-content;
            width: 25%;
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
            max-width: 200px;
            margin: 0;
            margin-bottom: 10px;
            position: relative;
        }
        select#orderType {
            width: 100%;
            padding: 10px;
            border: 2px solid #0077b6;
            border-radius: 5px;
            background-color: #f4f4f9;
            color: #333;
            font-size: 16px;
            cursor: pointer;
        }
        select#orderType:hover {
            background-color: #e2e2f2;
        }
        select#orderType:focus {
            outline: none;
            border-color: #0056b3;
        }
        option {
            padding: 10px;
        }
        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0,0,0,0.4);
            padding-top: 60px;
        }
        .modal-content {
            background-color: #fefefe;
            margin: 5% auto;
            padding: 20px;
            border: 1px solid #888;
            width: 80%;
            max-width: 500px;
            text-align: center;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.3);
        }
        .close {
            color: #aaa;
            float: right;
            font-size: 28px;
            font-weight: bold;
        }
        .close:hover,
        .close:focus {
            color: black;
            text-decoration: none;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <header>
        <jsp:include page="header.jsp" />
    </header>
    <main class="container">
    <%
    String orderType = request.getParameter("orderType");
    if (orderType == null) {
        orderType = "all";
    }
    %>
        <div class="order-history">
            <header>
                <h1>Coffee Order History</h1>
            </header>
            <div class="select-container">
                <select id="orderType" onchange="window.location.href='TippingSystemServlet?destination=orderHistory&orderType=' + this.value;">
                    <option value="all" <%= "all".equals(orderType) ? "selected" : "" %>>All Orders</option>
                    <option value="untipped" <%= "untipped".equals(orderType) ? "selected" : "" %>>Untipped Orders</option>
                    <option value="tipped" <%= "tipped".equals(orderType) ? "selected" : "" %>>Tipped Orders</option>
                </select>
            </div>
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
                                tipForm = "<form class='tipForm' action=\"TippingSystemServlet\" method=\"POST\">" +
                                          "<input type=\"hidden\" name=\"action\" value=\"addTip\">" +
                                          "<input type=\"hidden\" name=\"orderId\" value=\"" + order.getOrderId() + "\">" +
                                          "<input type=\"hidden\" name=\"currentPage\" value=\"" + request.getRequestURI() + "\">" +
                                          "<input type=\"number\" name=\"tipAmount\" placeholder=\"Enter tip amount\" min=\"0\" step=\"any\">" +
                                          "<input type=\"submit\" value=\"Add Tip\"></form>";
                            }

                            String rowStyle = order.getTipAmount() > 0 ? "tipped-order" : "";
                            %>
                            <tr class="<%=rowStyle%>" id="order-<%=order.getOrderId()%>">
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
                                <td class="tip-cell"><%= order.getTipAmount() > 0 ? String.format("%.2f", order.getTipAmount()) + " kr - Tipped" : tipForm %></td>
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
                    if (farms != null) {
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
                        <td colspan="2">No data available</td>
                    </tr>
                    <%
                    }
                    %>
                </tbody>
            </table>
        </div>
    </main>
    <div id="tipModal" class="modal">
        <div class="modal-content">
            <span class="close">&times;</span>
            <p id="modalMessage"></p>
        </div>
    </div>
    <footer>
        <jsp:include page="footer.jsp" />
    </footer>
    <script>
      $(document).ready(function(){
        $(".tipForm").submit(function(event){
          event.preventDefault();

          var $form = $(this);
          var formData = $form.serialize();
          var orderId = $form.find("input[name='orderId']").val();
          var tipAmount = $form.find("input[name='tipAmount']").val();

          $.post($form.attr("action"), formData)
            .done(function(response){
              $("#modalMessage").text("Thank you for adding a tip to order " + orderId + "!");
              $("#tipModal").css("display", "block");

              // Update the tip cell
              var tipCell = $("#order-" + orderId + " .tip-cell");
              tipCell.html(tipAmount + " kr - Tipped");
            })
            .fail(function(){
              alert("Something went wrong, please try again.");
            });
        });

        $(".close").click(function(){
          $("#tipModal").css("display", "none");
          location.reload();
        });

        $(window).click(function(event){
          if (event.target.id == "tipModal") {
            $("#tipModal").css("display", "none");
            location.reload();
          }
        });
      });
    </script>
</body>
</html>
