package ics.eao.tippingSystem;

import ics.ejb.tippingSystem.Customer;
import jakarta.ejb.Local;

@Local
public interface CustomerEAOLocal {
	public Customer findByCustomerId(int CustomerId);

}
