package ics.ejb.tippingSystem;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import java.io.PrintWriter;
import java.util.HashSet;
import java.util.List;

import ics.ejb.tippingSystem.facade.FacadeLocal;

@WebServlet("/TippingSystemServlet")
public class TippingSystemServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@EJB
	FacadeLocal facade;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// Always prepare the products and cart for display
		List<Product> products = facade.findAllProducts();
		request.setAttribute("products", products);

		Cart cart = (Cart) request.getSession().getAttribute("cart");
		if (cart == null) {
			cart = new Cart();
			request.getSession().setAttribute("cart", cart);
		}
		request.setAttribute("cart", cart);

		request.getRequestDispatcher("/index.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("action");
		if (action != null && action.equalsIgnoreCase("add")) {
			addToCart(request);
		} else if (action.equalsIgnoreCase("remove")) {
			removeFromCart(request);
		} // else if (action.equalsIgnoreCase("checkout")) {
			// Implement checkout logic here }
		else if (action.equalsIgnoreCase("executeOrder")) {
			executeOrder(request);
		}
		// Redirect to doGet to avoid re-posting data on refresh
		response.sendRedirect("TippingSystemServlet");
	}

	private void addToCart(HttpServletRequest request) {
		int productId = Integer.parseInt(request.getParameter("productId"));
		int quantity = Integer.parseInt(request.getParameter("quantity"));
		Product product = facade.findByProductId(productId); // Ensure this method exists in your facade
		Cart cart = (Cart) request.getSession().getAttribute("cart");
		if (cart == null) {
			cart = new Cart();
			request.getSession().setAttribute("cart", cart);
		}
		cart.addProduct(product, quantity);
	}

	private void removeFromCart(HttpServletRequest request) {
		int productId = Integer.parseInt(request.getParameter("productId"));
		Product product = facade.findByProductId(productId); // Ensure this method is implemented to fetch the product
		Cart cart = (Cart) request.getSession().getAttribute("cart");
		if (cart != null && product != null) {
			cart.removeProduct(product);
		}
	}

	private void executeOrder(HttpServletRequest request) {
	    HttpSession session = request.getSession();
	    Cart cart = (Cart) session.getAttribute("cart");
	    if (cart != null && !cart.isEmpty()) {
	        Order order = new Order();
	        // Assuming you have a way to set the customer, perhaps from the session
	        Customer customer = (Customer) session.getAttribute("customer");
	        if (customer != null) {
	            order.setCustomer(customer);
	        }
	        // Set other order properties if necessary, e.g., tip amount or reseller
	        order.setProducts(new HashSet<>(cart.getProductsInCart().keySet()));
	        order = facade.createOrder(order);  // Assuming you have a method to save the order
	        if (order != null && order.getOrderId() > 0) {
	            session.setAttribute("cart", new Cart());  // Clear the cart after the order is placed
	            request.setAttribute("orderSuccess", "Order placed successfully!");
	        } else {
	            request.setAttribute("orderError", "Failed to place the order.");
	        }
	    }

}