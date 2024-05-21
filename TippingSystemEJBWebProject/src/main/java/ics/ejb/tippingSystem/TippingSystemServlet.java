package ics.ejb.tippingSystem;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import ics.ejb.tippingSystem.facade.FacadeLocal;

@WebServlet("/TippingSystemServlet")
public class TippingSystemServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @EJB
    private FacadeLocal facade;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Product> products = facade.findAllProducts();
        request.setAttribute("products", products);
        
        List<Product> topSellingProducts = facade.findTopSellingProducts();
        request.setAttribute("topSellingProducts", topSellingProducts);

        String destination = request.getParameter("destination");
        if ("orderHistory".equals(destination)) {
            handleOrderHistory(request, response);
        } else {
            request.getRequestDispatcher("/index.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String currentPage = request.getParameter("currentPage");

        if (action != null) {
            if (action.equalsIgnoreCase("add")) {
                addToCart(request);
            } else if (action.equalsIgnoreCase("executeOrder")) {
                executeOrder(request);
            } else if (action.equalsIgnoreCase("addTip")) {
                addTip(request, response);
            } else if (action.equalsIgnoreCase("decrement")) {
                decrementProductQuantity(request);
            } else if ("finalizeOrder".equalsIgnoreCase(action)) {
                finalizeOrder(request, response);
            } else if ("clearCart".equalsIgnoreCase(action)) {
                clearCart(request);
            }
        }

        List<Order> orders = facade.findOrdersByCustomerId(1);
        request.getSession().setAttribute("customerOrders", orders);

        if (currentPage != null && !currentPage.isEmpty()) {
            response.sendRedirect(currentPage);
        } else {
            response.sendRedirect("TippingSystemServlet");
        }
    }

    private void addToCart(HttpServletRequest request) {
        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        Product product = facade.findByProductId(productId);
        Cart cart = (Cart) request.getSession().getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            request.getSession().setAttribute("cart", cart);
        }
        cart.addProduct(product, quantity);
    }

    private void executeOrder(HttpServletRequest request) {
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart != null && !cart.isEmpty()) {
            Order order = new Order();
            Customer customer = facade.findByCustomerId(1);
            Reseller reseller = facade.findByResellerId(1);

            if (customer != null && reseller != null) {
                order.setCustomer(customer);
                order.setReseller(reseller);

                Set<OrderProduct> orderProducts = new HashSet<>();
                for (Map.Entry<Product, Integer> entry : cart.getProductsInCart().entrySet()) {
                    OrderProduct orderProduct = new OrderProduct();
                    orderProduct.setProduct(entry.getKey());
                    orderProduct.setOrder(order);
                    orderProduct.setQuantity(entry.getValue());
                    orderProduct.setTipAmount(0.0);

                    orderProducts.add(orderProduct);
                }

                order.setOrderProducts(orderProducts);
                facade.createOrder(order);

                session.setAttribute("cart", new Cart());
                session.setAttribute("orderStatus", "Order placed successfully!");
                session.setAttribute("currentOrder", order);
            } else {
                session.setAttribute("orderStatus", "Failed to place the order due to missing customer or reseller.");
            }
        } else {
            session.setAttribute("orderStatus", "Cart is empty.");
        }
    }

    private void addTip(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        double tipAmount = Double.parseDouble(request.getParameter("tipAmount"));
        Order order = facade.findByOrderId(orderId);
        
        if (order != null) {
            order.distributeTip(tipAmount);
            facade.updateOrder(order);

            for (OrderProduct orderProduct : order.getOrderProducts()) {
                Farm farm = orderProduct.getProduct().getFarm();
                if (farm != null) {
                    double currentTotalTip = farm.getTotalTip();
                    double productTip = orderProduct.getTipAmount() * orderProduct.getQuantity();
                    farm.setTotalTip(currentTotalTip + productTip);
                    facade.updateFarm(farm);
                }
            }

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("{\"status\":\"success\", \"message\":\"Tip added successfully!\"}");
        } else {
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("{\"status\":\"error\", \"message\":\"Order not found.\"}");
        }
    }


    private void finalizeOrder(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        Order order = (Order) session.getAttribute("currentOrder");
        double tipAmount = Double.parseDouble(request.getParameter("tipAmount"));

        if (order != null) {
            order.setTipAmount(tipAmount);
            order.distributeTip(tipAmount);
            facade.updateOrder(order);
            
            for (OrderProduct orderProduct : order.getOrderProducts()) {
                Farm farm = orderProduct.getProduct().getFarm();
                if (farm != null) {
                    double currentTotalTip = farm.getTotalTip();
                    double productTip = orderProduct.getTipAmount() * orderProduct.getQuantity();
                    farm.setTotalTip(currentTotalTip + productTip);
                    facade.updateFarm(farm);
                }
            }

            double totalCost = 0.0;
            for (OrderProduct op : order.getOrderProducts()) {
                totalCost += op.getProduct().getProductPrice() * op.getQuantity();
            }
            totalCost += tipAmount;

            session.setAttribute("tipAmount", tipAmount);
            session.setAttribute("order", order);
            session.setAttribute("totalCost", totalCost);

            session.removeAttribute("currentOrder");
            session.setAttribute("orderStatus", "Order placed successfully with tip!");
            response.sendRedirect("thankyouorder.jsp");

            session.removeAttribute("cart");
        } else {
            session.setAttribute("orderStatus", "Failed to finalize the order.");
        }
    }

    private void handleOrderHistory(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String orderType = request.getParameter("orderType");
        List<Order> orders;
        if ("tipped".equals(orderType)) {
            orders = facade.findTippedOrders();
        } else if ("untipped".equals(orderType)) {
            orders = facade.findUntippedOrders();
        } else {
            orders = facade.findOrdersByCustomerId(1);
        }
        request.setAttribute("customerOrders", orders);

        List<Farm> farms = facade.findAllFarms();
        if (farms == null) {
            farms = new ArrayList<>(); // Se till att farms aldrig är null
        }
        request.setAttribute("farms", farms);

        request.getRequestDispatcher("/orderHistory.jsp").forward(request, response);
    }


    private void decrementProductQuantity(HttpServletRequest request) {
        int productId = Integer.parseInt(request.getParameter("productId"));
        Product product = facade.findByProductId(productId);
        Cart cart = (Cart) request.getSession().getAttribute("cart");
        if (cart != null && product != null) {
            if (cart.getProductsInCart().containsKey(product)) {
                int quantity = cart.getProductsInCart().get(product);
                if (quantity > 1) {
                    cart.getProductsInCart().put(product, quantity - 1);
                } else {
                    cart.removeProduct(product);
                }
            }
        }
    }

    private void clearCart(HttpServletRequest request) {
        HttpSession session = request.getSession();
        session.setAttribute("cart", new Cart());
    }
}
