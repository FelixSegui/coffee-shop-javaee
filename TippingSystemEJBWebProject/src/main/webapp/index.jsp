<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="ics.ejb.tippingSystem.Order" %>
<%@ page import="ics.ejb.tippingSystem.Reseller" %>
<%@ page import="ics.ejb.tippingSystem.Farm" %>
<%@ page import="ics.ejb.tippingSystem.Customer" %>
<%@ page import="ics.ejb.tippingSystem.Product" %>
<%@ page import="ics.eao.tippingSystem.ResellerEAOImpl" %>
<%@ page import="ics.eao.tippingSystem.CustomerEAOImpl" %>
<%@ page import="ics.eao.tippingSystem.ProductEAOImpl" %>
<%@ page import="ics.eao.tippingSystem.ResellerEAOLocal" %>
<%@ page import="ics.eao.tippingSystem.CustomerEAOLocal" %>
<%@ page import="ics.eao.tippingSystem.ProductEAOLocal" %>
<%@ page import="ics.ejb.tippingSystem.facade.Facade" %>
<%@ page import="ics.ejb.tippingSystem.facade.FacadeLocal" %>
<%@ page import="ics.exceptions.tippingSystem.MyExceptions" %>
<%@ page import="ics.ejb.tippingSystem.TippingSystemServlet" %>



<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Coffee Order</title>
    <style>
   
        /* Add your CSS styles here */
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 8px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
    </style>
    
</head>
<body>

<header>
    <nav>
        <h1 style="flex-grow:1; text-align:center;">Coffee Order</h1>
        <a href="#checkout">Checkout</a> <a href="#info">About</a>
    </nav>
</header>
<main>
    <h2>New Coffee Order</h2>
    <h3>funkar ej</h3>
     <table>
        <thead>
            <tr>
                <th>Product</th>
                <th>Description</th>
                <th>Price</th>
            </tr>
        </thead>
        <tbody>
         <div class="grid-container">
        <% 
        
                List<Product> findAllProducts = (List<Product>) request.getAttribute("products");
                if(findAllProducts != null) {
                    for(Product product: findAllProducts) {
            %>
            <tr>
                <td><%= product.getProductName() %></td>
                <td><%= product.getProductInfo() %></td>
                <td><%= product.getProductPrice() %></td>
            </tr>
            <input type="button" name="btnAdd" id="btnAdd" value="Add Order">
            <% 
  
            }
        }
        %>
 
        </tbody>
    </table>
</main>

</body>
</html>
