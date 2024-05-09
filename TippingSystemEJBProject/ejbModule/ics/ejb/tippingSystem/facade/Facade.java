package ics.ejb.tippingSystem.facade;

import ics.ejb.tippingSystem.Customer;

import java.util.List;

import ics.eao.tippingSystem.CustomerEAOLocal;
import ics.eao.tippingSystem.ProductEAOLocal;
import ics.eao.tippingSystem.ResellerEAOLocal;
import ics.ejb.tippingSystem.Product;
import ics.ejb.tippingSystem.Reseller;
import jakarta.ejb.EJB;
import jakarta.ejb.Stateless;

@Stateless
public class Facade implements FacadeLocal {
	@EJB
	private ProductEAOLocal ProductEAO;
	@EJB
	private CustomerEAOLocal CustomerEAO;
	@EJB
	private ResellerEAOLocal ResellerEAO;

	
	
	public Facade() {

	}

	public Product findByProductId(int ProductId) {
		return ProductEAO.findByProductId(ProductId);
	}
	
	public List<Product> findAllProducts() {
		return ProductEAO.findAllProducts();
	}
	
	

	public Customer findByCustomerId(int CustomerId) {
		return CustomerEAO.findByCustomerId(CustomerId);
	}
	
	public Reseller findByResellerId(int resellerId) {
		return ResellerEAO.findByResellerId(resellerId);
	}
	
    @Override
    public List<Product> findAllProducts() {
        return ProductEAO.findAllProducts();  // Assuming ProductEAOLocal has this method.
    }
    
    

}
