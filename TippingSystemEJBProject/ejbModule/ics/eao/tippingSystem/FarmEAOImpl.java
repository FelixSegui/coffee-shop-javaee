package ics.eao.tippingSystem;

import java.util.List;

import ics.ejb.tippingSystem.Farm;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

/**
 * Session Bean implementation class FarmEAOImpl
 */
@Stateless
public class FarmEAOImpl implements FarmEAOLocal {
	
	@PersistenceContext(unitName="LabEJBSql")
	private EntityManager em;

    /**
     * Default constructor. 
     */
    public FarmEAOImpl() {
    }
	
	@Override	
	public List<Farm> findAllFarms(){
		return em.createNamedQuery("Farm.findAll", Farm.class).getResultList();
	}
	
	@Override
	public void updateFarm(Farm farm) {
		em.merge(farm);
	}
    	
	}
    
