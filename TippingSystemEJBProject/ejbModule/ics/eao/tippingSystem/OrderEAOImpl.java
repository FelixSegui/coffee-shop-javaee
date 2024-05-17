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
	public List<Order> findOrdersByCustomerId(int customerId) {
	    return em.createQuery("SELECT o FROM Order o WHERE o.customer.customerId = :customerId", Order.class)
	             .setParameter("customerId", customerId)
	             .getResultList();
	}
	
	@Override
	public void updateOrder(Order order) {
		em.merge(order);
	}

	
	@Override
	public List<Order> findAllOrders() {
		return em.createNamedQuery("Order.findAll", Order.class).getResultList();
	}
	
    @Override
    public List<Order> findTippedOrders() {
        return em.createQuery("SELECT o FROM Order o WHERE o.tipAmount > 0", Order.class).getResultList();
    }

    @Override
    public List<Order> findUntippedOrders() {
        return em.createQuery("SELECT o FROM Order o WHERE o.tipAmount = 0", Order.class).getResultList();
    }
	
	

}
