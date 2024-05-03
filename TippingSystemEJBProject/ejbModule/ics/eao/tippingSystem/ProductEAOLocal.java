package ics.eao.tippingSystem;

import ics.ejb.tippingSystem.Product;
import jakarta.ejb.Local;

@Local
public interface ProductEAOLocal {
	public Product findByProductId(int ProductId); 
}
