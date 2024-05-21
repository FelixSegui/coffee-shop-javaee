package ics.ejb.tippingSystem;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import ics.ejb.tippingSystem.facade.FacadeLocal;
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


@WebServlet("/RestServlet/*")
public class RestServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

    public RestServlet() {
        super();

    }
    

    	
    	@EJB
    	FacadeLocal facade;
           
    	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	    String pathInfo = request.getPathInfo();
    	    String productId = request.getParameter("productId");
    	    String resellerId = request.getParameter("resellerId");


    	    if (productId != null && !productId.isEmpty()) {
    	        try {
    	            int id = Integer.parseInt(productId);
    	            Product product = facade.findByProductId(id);
    	            
    	            if (product != null) {
    	                sendAsJson(response, product);
    	            } else {
    	                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Product not found");
    	            }
    	        } catch (NumberFormatException e) {
    	            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid product ID format");
    	        }
    	    } else if (resellerId != null && !resellerId.isEmpty()) {
    	    	try {
    	    		int id = Integer.parseInt(resellerId);
    	    		Reseller reseller = facade.findByResellerId(id);
    	    		
    	    		if (reseller != null) {
    	    			sendAsJson(response, reseller);
    	    		} else {
    	    			response.sendError(HttpServletResponse.SC_NOT_FOUND, "Reseller not found");
    	    		}
				} catch (NumberFormatException e) {
					response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid reseller ID format");
				}
    	    } else {
    	    	    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing parameters");
    	    }
    	}
    	
    	@Override
    	
    	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	    String action = request.getParameter("action");

    	    if ("findReseller".equals(action)) {
    	        String resellerIdStr = request.getParameter("resellerId");
    	        try {
    	            int resellerId = Integer.parseInt(resellerIdStr);
    	            Reseller reseller = facade.findByResellerId(resellerId);
    	            if (reseller != null) {
    	                sendResellerAsJson(response, reseller);
    	            } else {
    	                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Reseller not found");
    	            }
    	        } catch (NumberFormatException e) {
    	            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid reseller ID format");
    	        }
    	    } else if ("resellers".equals(action)) {
    	        List<Reseller> resellers = facade.findAllResellers();
    	        request.getSession().setAttribute("resellers", resellers);
    	        response.sendRedirect("reseller.jsp");
    	    } else if ("products".equals(action)) {
    	        response.sendRedirect("crud.jsp");
    	    } else {
    	        response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid action");
    	    }
    	}




    	
    	protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	    String pathInfo = request.getPathInfo();

    	    if (pathInfo == null || pathInfo.equals("/")) {
    	        response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Product ID is missing");
    	        return;
    	    }

    	    String[] splits = pathInfo.split("/");
    	    if (splits.length != 2) {
    	        response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid URL format");
    	        return;
    	    }

    	    String id = splits[1];

    	    BufferedReader reader = request.getReader();
    	    Product p = parseJsonProduct(reader);

    	    if (p == null) {
    	        response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid product data");
    	        return;
    	    }

    	    if (!id.equals(p.getProductId())) {
    	        response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Product ID mismatch");
    	        return;
    	    }

    	    try {
    	        sendAsJson(response, p);
    	    } catch (Exception e) {
    	        e.printStackTrace();
    	        response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Product update failed");
    	    }
    	}
    	
    	private void sendAsJson(HttpServletResponse response, Product product) throws IOException {
    	    response.setContentType("application/json");
    	    response.setCharacterEncoding("UTF-8");
    	    PrintWriter out = response.getWriter();
    	    
    	    JsonObjectBuilder jsonBuilder = Json.createObjectBuilder()
    	        .add("id", product.getProductId())
    	        .add("name", product.getProductName())
    	        .add("price", product.getProductPrice())
    	        .add("info", product.getProductInfo() != null ? product.getProductInfo() : "")
    	        .add("farm", product.getFarm() != null ? product.getFarm().getFarmName() : "");
    	    
    	    JsonObject json = jsonBuilder.build();
    	    out.print(json.toString());
    	    out.flush();
    	}

    	private void sendAsJson(HttpServletResponse response, Reseller reseller) throws IOException {
    	    response.setContentType("application/json");
    	    response.setCharacterEncoding("UTF-8");
    	    PrintWriter out = response.getWriter();

    	    JsonObjectBuilder jsonBuilder = Json.createObjectBuilder()
    	        .add("id", reseller.getResellerId())
    	        .add("name", reseller.getResellerName())
    	        .add("address", reseller.getResellerAddress());

    	    JsonObject json = jsonBuilder.build();
    	    out.print(json.toString());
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
    			private void sendResellerAsJson(HttpServletResponse response, Reseller reseller) throws IOException {
    			    PrintWriter out = response.getWriter();
    			    response.setContentType("application/json");

    			    if (reseller != null) {
    			        JsonObjectBuilder orderJson = Json.createObjectBuilder();
    			        orderJson.add("id", reseller.getResellerId());
    			        orderJson.add("name", reseller.getResellerName());
    			        orderJson.add("address", reseller.getResellerAddress());
    			        JsonArrayBuilder productsArray = Json.createArrayBuilder();
    			 

    			        out.print(orderJson.build().toString());
    			    } else {
    			        out.print("{}");
    			    }
    			    out.flush();
    			} }




