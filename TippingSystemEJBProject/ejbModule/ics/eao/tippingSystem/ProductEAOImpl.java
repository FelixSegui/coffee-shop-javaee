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

    @Override
    public List<Product> findAllProducts() {
        return em.createNamedQuery("Product.findAll", Product.class).getResultList();
    }
    
    @Override
    public List<Product> findTopSellingProducts() {
        TypedQuery<Product> query = em.createQuery(
            "SELECT p FROM Product p JOIN p.orderProducts op GROUP BY p ORDER BY SUM(op.quantity) DESC", 
            Product.class
        );
        return query.setMaxResults(3).getResultList();
    }
}
