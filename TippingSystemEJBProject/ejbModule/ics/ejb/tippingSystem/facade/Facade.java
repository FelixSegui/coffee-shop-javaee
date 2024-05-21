package ics.ejb.tippingSystem.facade;

import ics.ejb.tippingSystem.Customer;
import ics.ejb.tippingSystem.Farm;
import ics.ejb.tippingSystem.Order;

import java.util.List;

import ics.eao.tippingSystem.CustomerEAOLocal;
import ics.eao.tippingSystem.FarmEAOLocal;
import ics.eao.tippingSystem.OrderEAOLocal;
import ics.eao.tippingSystem.ProductEAOLocal;
import ics.eao.tippingSystem.ResellerEAOLocal;
import ics.ejb.tippingSystem.Product;
import ics.ejb.tippingSystem.Reseller;
import jakarta.ejb.EJB;
import jakarta.ejb.Stateless;

@Stateless
public class Facade implements FacadeLocal {
	@EJB
	private ProductEAOLocal ProductEAO;
	@EJB
	private CustomerEAOLocal CustomerEAO;
	@EJB
	private ResellerEAOLocal ResellerEAO;
	@EJB
	private OrderEAOLocal OrderEAO;
	@EJB
	private FarmEAOLocal FarmEAO;
	
	

	
	
	public Facade() {

	}

	public Product findByProductId(int ProductId) {
		return ProductEAO.findByProductId(ProductId);
	}

	public Customer findByCustomerId(int CustomerId) {
		return CustomerEAO.findByCustomerId(CustomerId);
	}
	
	public Reseller findByResellerId(int resellerId) {
		return ResellerEAO.findByResellerId(resellerId);
	}
	
	public Order findByOrderId(int orderId) {
		return OrderEAO.findByOrderId(orderId);
	}
	
	public void updateOrder(Order order) {
		OrderEAO.updateOrder(order);
	}
	
	@Override
	public void updateFarm(Farm farm) {
		FarmEAO.updateFarm(farm);
	}
	
	
    @Override
    public List<Product> findAllProducts() {
        return ProductEAO.findAllProducts();  // Assuming ProductEAOLocal has this method.
    }
  
    @Override
    public List<Order> findOrdersByCustomerId(int customerId) {
        return OrderEAO.findOrdersByCustomerId(customerId);
    }
    
    @Override
	public List<Farm> findAllFarms() {
		return FarmEAO.findAllFarms();
	}
    
    @Override
    public List<Product> findTopSellingProducts() {
        return ProductEAO.findTopSellingProducts();
    }


    
    @Override
	public Order createOrder(Order order) {
		return OrderEAO.createOrder(order); // Assuming OrderEAOLocal has this method.
	}
    
    public List<Order> findTippedOrders() {
        return OrderEAO.findTippedOrders();
    }

    public List<Order> findUntippedOrders() {
        return OrderEAO.findUntippedOrders();
    }

	public List<Reseller> findAllResellers() {
		return ResellerEAO.findAllResellers();
	}
    
    

}
