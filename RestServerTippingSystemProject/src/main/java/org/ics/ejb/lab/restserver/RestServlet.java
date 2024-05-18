package org.ics.ejb.lab.restserver;

import jakarta.ejb.EJB;
import jakarta.json.Json;
import jakarta.json.JsonArray;
import jakarta.json.JsonArrayBuilder;
import jakarta.json.JsonObject;
import jakarta.json.JsonObjectBuilder;
import jakarta.json.JsonReader;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import ics.ejb.tippingSystem.Product;
import ics.ejb.tippingSystem.facade.FacadeLocal;

/**
 * Servlet implementation class RestServlet
 */
@WebServlet("/RestServlet/*")
public class RestServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	@EJB
	FacadeLocal facade;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RestServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		String pathInfo = request.getPathInfo();
		
		if (pathInfo == null || pathInfo.equals("/")) {
			System.out.println("Alla");
			System.out.println(pathInfo);
			
			List<ics.ejb.tippingSystem.Product> allProducts = facade.findAllProducts();
			sendAsJson(response, allProducts);
			return;
		}
		String[] splits = pathInfo.split("/");
		
		if(splits.length != 2) {
			System.out.println("Alla2");
			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
			return;
		}
		String id = splits[1];
		Product product = facade.findByProductId(Integer.parseInt(id));
		sendAsJson(response, product);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
		
		String pathInfo = request.getPathInfo();
		if (pathInfo == null || pathInfo.equals("/")) {
			
			BufferedReader reader = request.getReader(); //Läs data Json
			
			Product p = parseJsonProduct(reader);
			
			try {
				p = facade.createProduct(p);
			}catch(Exception e) {
				System.out.println("duplicate key");
			}
			sendAsJson(response, p);
		}
	}

	/**
	 * @see HttpServlet#doPut(HttpServletRequest, HttpServletResponse)
	 */
	protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String pathInfo = request.getPathInfo();
		
		if (pathInfo == null || pathInfo.equals("/")) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
			return;
		}
		String[] splits = pathInfo.split("/");
		if (splits.length != 2) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
			return;
		}
		String id = splits[1];
		
		BufferedReader reader = request.getReader();
		
		Product p = parseJsonProduct(reader);
		
		try {
            p = facade.updateProduct(p);
		} catch (Exception e) {
			System.out.println("facade Update Error");
		}
		sendAsJson(response, p);
	}

	/**
	 * @see HttpServlet#doDelete(HttpServletRequest, HttpServletResponse)
	 */
	protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String pathInfo = request.getPathInfo();
		
		if (pathInfo == null || pathInfo.equals("/")) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
			return;
		}
		String[] splits = pathInfo.split("/");
		
		if (splits.length != 2) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
			return;
		}
		String id = splits[1];
		Product product = facade.findByProductId(Integer.parseInt(id));
		if (product != null) {
			facade.removeProduct(product);
		}
		sendAsJson(response, product);
	}

	private void sendAsJson(HttpServletResponse response, Product product) throws IOException {
		
		PrintWriter out = response.getWriter();
		response.setContentType("application/json");
		
		if (product != null) {
			out.print("{\"id\":");
			out.print("\"" + product.getProductId() + "\"");
			out.print(",\"name\":");
			out.print("\"" + product.getProductName() + "\"");
			out.print(",\"price\":");
			out.print("\"" + product.getProductPrice() + "\"}");
		} else {
			out.print("{ }");
		}
		out.flush();
	}

	private void sendAsJson(HttpServletResponse response, List<Product> products) throws IOException {

		PrintWriter out = response.getWriter();
		response.setContentType("application/json");

		
		if (products != null) {
			JsonArrayBuilder array = Json.createArrayBuilder();
			for (ics.ejb.tippingSystem.Product p : products) {
				JsonObjectBuilder o = Json.createObjectBuilder();
				o.add("id", String.valueOf(p.getProductId()));
				o.add("name", p.getProductName());
				o.add("price", String.valueOf(p.getProductPrice()));
				array.add(o);
			}
			JsonArray jsonArray = array.build();
			
			System.out.println("Product Rest: "+jsonArray);
			out.print(jsonArray);
		} else {
			out.print("[]");
		}
			out.flush();
			}

			private Product parseJsonProduct(BufferedReader br) {
				
				JsonReader jsonReader = null;
				JsonObject jsonRoot = null;
				
				jsonReader = Json.createReader(br);
				jsonRoot = jsonReader.readObject();
				
				System.out.println("JsoonRoot: "+jsonRoot);
				
				Product product  = new Product();
				product.setProductId(Integer.parseInt(jsonRoot.getString("id")));
				product.setProductName(jsonRoot.getString("name"));
				
				product.setProductPrice(Double.parseDouble(jsonRoot.getString("price")));
				
				return product;
				
			}
}
