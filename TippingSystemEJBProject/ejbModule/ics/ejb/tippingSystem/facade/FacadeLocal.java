package ics.ejb.tippingSystem.facade;

import ics.ejb.tippingSystem.Product;
import jakarta.ejb.Local;

@Local
public interface FacadeLocal {
public Product findProductByProductId(int ProductId);
}
