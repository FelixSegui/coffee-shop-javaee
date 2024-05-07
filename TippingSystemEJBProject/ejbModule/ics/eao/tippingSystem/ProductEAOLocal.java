package ics.eao.tippingSystem;

import java.util.List;

import ics.ejb.tippingSystem.Product;
import jakarta.ejb.Local;

@Local
public interface ProductEAOLocal {
	public Product findByProductId(int ProductId); 
	List<Product> findAllProducts();
	
}
