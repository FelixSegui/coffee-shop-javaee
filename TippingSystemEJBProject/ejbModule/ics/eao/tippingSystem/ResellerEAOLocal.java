package ics.eao.tippingSystem;

import java.util.List;

import ics.ejb.tippingSystem.Reseller;
import jakarta.ejb.Local;

@Local
public interface ResellerEAOLocal {
	public Reseller findByResellerId(int resellerId);
	
	public List<Reseller> findAllResellers();

}
