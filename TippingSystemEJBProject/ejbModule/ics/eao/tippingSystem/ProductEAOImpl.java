package ics.eao.tippingSystem;

import java.util.List;

import ics.ejb.tippingSystem.Product;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;

/**
 * Session Bean implementation class ProductEAOImpl
 */
@Stateless
public class ProductEAOImpl implements ProductEAOLocal {
   
	@PersistenceContext(unitName="LabEJBSql")
	private EntityManager em;
	/**
	* Default constructor.
	*/
	public ProductEAOImpl() {
	}
	public Product findByProductId(int ProductId){
	return em.find(Product.class, ProductId);
	}
	
	public List <Product> findAllProducts(){
		TypedQuery<Product> query = em.createNamedQuery("Product.findAll", Product.class);
		return query.getResultList();
		
		}
}

