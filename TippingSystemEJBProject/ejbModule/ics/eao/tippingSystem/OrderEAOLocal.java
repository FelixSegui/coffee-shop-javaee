package ics.eao.tippingSystem;

import java.util.List;

import ics.ejb.tippingSystem.Order;
import jakarta.ejb.Local;

@Local
public interface OrderEAOLocal {

	Order createOrder(Order order);

	Order findByOrderId(int orderId);

	List<Order> findAllOrders();
	
	List<Order> findOrdersByCustomerId(int customerId);

	void updateOrder(Order order);

	List<Order> findTippedOrders();

	List<Order> findUntippedOrders();
	
	
	

}
