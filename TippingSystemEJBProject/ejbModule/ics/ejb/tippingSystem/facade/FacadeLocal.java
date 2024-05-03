package ics.ejb.tippingSystem.facade;

import ics.ejb.tippingSystem.Customer;
import ics.ejb.tippingSystem.Product;
import jakarta.ejb.Local;

@Local
public interface FacadeLocal {
public Product findByProductId(int ProductId);
public Customer findByCustomerId(int CustomerId);
}
