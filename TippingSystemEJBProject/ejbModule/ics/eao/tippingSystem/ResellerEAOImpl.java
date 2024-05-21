package ics.eao.tippingSystem;

import java.util.List;

import ics.ejb.tippingSystem.Reseller;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

/**
 * Session Bean implementation class ResellerEAOImpl
 */
@Stateless
public class ResellerEAOImpl implements ResellerEAOLocal {

	@PersistenceContext(unitName = "LabEJBSql")

	private EntityManager em;

	/**
	 * Default constructor.
	 */
	public ResellerEAOImpl() {

		// TODO Auto-generated constructor stub
	}

	public Reseller findByResellerId(int resellerId) {

		return em.find(Reseller.class, resellerId);
	}

	public List<Reseller> findAllResellers() {
		return em.createNamedQuery("Reseller.findAll", Reseller.class).getResultList();
	}

}
