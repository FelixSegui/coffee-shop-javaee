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
    <link rel="stylesheet" type="text/css" href="css/orderHistory.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
    <meta charset="UTF-8">
    <title>Coffee Order History</title>
  
 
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
