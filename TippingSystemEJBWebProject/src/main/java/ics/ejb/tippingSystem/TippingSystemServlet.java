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

		}  else if (action.equalsIgnoreCase("executeOrder")) {
			  executeOrder(request); }
			 
		
		// go to checkout from buttom and redirect to checkout.jsp
			else if (action != null && action.equalsIgnoreCase("checkout")) {
				 String tipOptionStr = request.getParameter("tip");
		        double tip = 0.0;
		        if (tipOptionStr != null && !tipOptionStr.isEmpty()) {
		            double tipOption = Double.parseDouble(tipOptionStr) / 100.0;
		          
		        }
		        // Forward the request to checkout.jsp
				
		        request.getRequestDispatcher("/checkout.jsp").forward(request, response);
		        return;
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
	        Customer customer = facade.findByCustomerId(1); // Assuming single customer for simplicity
	        Reseller reseller = facade.findByResellerId(1); // Assuming single reseller for simplicity

	        if (customer != null && reseller != null) {
	            order.setCustomer(customer);
	            order.setReseller(reseller);

	            Set<OrderProduct> orderProducts = new HashSet<>();
	            for (Map.Entry<Product, Integer> entry : cart.getProductsInCart().entrySet()) {
	                OrderProduct orderProduct = new OrderProduct();
	                orderProduct.setProduct(entry.getKey());
	                orderProduct.setOrder(order);
	                orderProduct.setQuantity(entry.getValue());

	                orderProducts.add(orderProduct);
	            }

	            order.setOrderProducts(orderProducts);
	            facade.createOrder(order); // Handle transaction boundaries as needed

	            session.setAttribute("cart", new Cart());
	            session.setAttribute("orderStatus", "Order placed successfully!");
	        } else {
	            session.setAttribute("orderStatus", "Failed to place the order due to missing customer or reseller.");
	        }
	    } else {
	        session.setAttribute("orderStatus", "Cart is empty.");
	    }
	}

}

