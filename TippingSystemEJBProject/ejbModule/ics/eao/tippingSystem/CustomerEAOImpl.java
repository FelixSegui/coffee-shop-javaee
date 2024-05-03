package ics.eao.tippingSystem;

import ics.ejb.tippingSystem.Customer;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

@Stateless
public class CustomerEAOImpl implements CustomerEAOLocal {

	@PersistenceContext(unitName = "LabEJBSql")
	private EntityManager em;

	public CustomerEAOImpl() {
	}

	public Customer findByCustomerId(int customerId) {
		return em.find(Customer.class, customerId);
	}

	public void addCustomer(Customer customer) {
		em.persist(customer);
	}

	public void updateCustomer(Customer customer) {
		em.merge(customer);
	}

	public void deleteCustomer(int customerId) {
		Customer customer = this.findByCustomerId(customerId);
		if (customer != null) {
			em.remove(customer);
		}

	}
}
