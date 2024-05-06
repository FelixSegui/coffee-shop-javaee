package ics.ejb.tippingSystem;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

import ics.ejb.tippingSystem.facade.FacadeLocal;

@WebServlet("TippingSystemServlet")
public class TippingSystemServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@EJB
	FacadeLocal facade;
	public TippingSystemServlet() {
		super();
	}

	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		PrintWriter out = response.getWriter();
		out.println("<!DOCTYPE html>");
		out.println("<html>");
		out.println("<head><title>Coffee Order</title>");
		out.println("<meta charset=\"ISO-8859-1\"></head>");
		out.println("<body>");
		out.println("</body></html>");
		
		out.println("<h2>Product</h2>");

		Product product = facade.findByProductId(2);
		if (product != null) {
		out.print("<p>" + product.getProductName() + " ");
		out.print(product.getProductPrice()+" kr </p>");
		}
		else {
		out.print("<p>" + "Produkten finns inte."+ "</p>");
		}
		out.println("</body></html>");
		
		out.println("<h2>Customer</h2>");
		
		Customer customer = facade.findByCustomerId(2);
		if (customer != null) {
			out.print("<p>" + customer.getCustomerName() + " ");
			out.print(customer.getCustomerEmail() + "</p>");
			
		}
		out.println("<h2>Reseller</h2>");

		Reseller reseller = facade.findByResellerId(2);
		if (reseller != null) {
			out.print("<p>" + reseller.getResellerName() + " ");
			out.print(reseller.getResellerAddress() + "</p>");
		}
		else {
			out.print("<p>" + "Resellern finns inte." + "</p>");
		}
		
		out.close(); }
	

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
