package ics.ejb.tippingSystem;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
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

        String destination = request.getParameter("destination");
        if ("orderHistory".equals(destination)) {
            handleOrderHistory(request, response);
        } else {
            request.getRequestDispatcher("/index.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equalsIgnoreCase(action)) {
            addToCart(request);
        } else if ("remove".equalsIgnoreCase(action)) {
            removeFromCart(request);
        } else if ("executeOrder".equalsIgnoreCase(action)) {
            executeOrder(request, response);
        } else if ("addTip".equalsIgnoreCase(action)) {
            addTip(request);
        } else if ("finalizeOrder".equalsIgnoreCase(action)) {
            finalizeOrder(request, response);
        }

        List<Order> orders = facade.findOrdersByCustomerId(1); // Assume default customer ID
        request.getSession().setAttribute("customerOrders", orders);
        response.sendRedirect("TippingSystemServlet");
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

    private void removeFromCart(HttpServletRequest request) {
        int productId = Integer.parseInt(request.getParameter("productId"));
        Product product = facade.findByProductId(productId);
        Cart cart = (Cart) request.getSession().getAttribute("cart");
        if (cart != null && product != null) {
            cart.removeProduct(product);
        }
    }

    private void executeOrder(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart != null && !cart.isEmpty()) {
            Order order = new Order();
            Customer customer = facade.findByCustomerId(1);  // Assume default customer ID
            Reseller reseller = facade.findByResellerId(1);  // Assume default reseller ID

            if (customer != null && reseller != null) {
                order.setCustomer(customer);
                order.setReseller(reseller);

                Set<OrderProduct> orderProducts = new HashSet<>();
                for (Map.Entry<Product, Integer> entry : cart.getProductsInCart().entrySet()) {
                    OrderProduct orderProduct = new OrderProduct();
                    orderProduct.setProduct(entry.getKey());
                    orderProduct.setOrder(order);
                    orderProduct.setQuantity(entry.getValue());
                    orderProduct.setTipAmount(0.0);  // Tip initially set to 0

                    orderProducts.add(orderProduct);
                }

                order.setOrderProducts(orderProducts);
                facade.createOrder(order);

                session.setAttribute("currentOrder", order);  // Save order in session to add tip
            } else {
                session.setAttribute("orderStatus", "Failed to place the order due to missing customer or reseller.");
            }
        } else {
            session.setAttribute("orderStatus", "Cart is empty.");
        }
    }

    private void addTip(HttpServletRequest request) {
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        double tipAmount = Double.parseDouble(request.getParameter("tipAmount"));
        Order order = facade.findByOrderId(orderId);
        if (order != null) {
            order.distributeTip(tipAmount);
            facade.updateOrder(order);
            request.getSession().setAttribute("tipStatus", "Tip added successfully!");
        } else {
            request.getSession().setAttribute("tipStatus", "Order not found.");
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

            session.removeAttribute("currentOrder");
            session.setAttribute("orderStatus", "Order placed successfully with tip!");
            response.sendRedirect("thankyou.jsp");  // Redirect to confirmation page
            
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
        request.setAttribute("farms", farms);

        request.getRequestDispatcher("/orderHistory.jsp").forward(request, response);
    }
}

