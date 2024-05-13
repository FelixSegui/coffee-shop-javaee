package ics.eao.tippingSystem;

import java.util.List;

import ics.ejb.tippingSystem.Order;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

/**
 * Session Bean implementation class OrderEAOImpl
 */
@Stateless
public class OrderEAOImpl implements OrderEAOLocal {

	@PersistenceContext(unitName = "LabEJBSql")
	private EntityManager em;

	@Override
	public Order createOrder(Order order) {
		em.persist(order);
		return order;
	}
	
	@Override
	public Order findByOrderId(int orderId) {
		return em.find(Order.class, orderId);
	}
	
	@Override
	public List<Order> findAllOrders() {
		return em.createNamedQuery("Order.findAll", Order.class).getResultList();
	}
	
	

}
