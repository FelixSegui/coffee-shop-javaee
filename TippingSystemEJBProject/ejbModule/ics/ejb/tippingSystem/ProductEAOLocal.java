package ics.ejb.tippingSystem;

import jakarta.ejb.Local;

@Local
public interface ProductEAOLocal {
	public Product findByProductId(int ProductId); 
}
