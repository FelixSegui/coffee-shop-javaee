package ics.ejb.tippingSystem.facade;

import ics.ejb.tippingSystem.Product;
import ics.ejb.tippingSystem.ProductEAOLocal;
import jakarta.ejb.EJB;
import jakarta.ejb.Stateless;

@Stateless
public class Facade implements FacadeLocal {
@EJB
private ProductEAOLocal ProductEAO;

/**
* Default constructor.
*/
public Facade() {
// TODO Auto-generated constructor stub
}
public Product findByProductId(int ProductId){
return ProductEAO.findByProductId(ProductId);
}
}
