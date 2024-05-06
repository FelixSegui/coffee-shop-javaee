package ics.eao.tippingSystem;

import ics.ejb.tippingSystem.Reseller;
import jakarta.ejb.Local;

@Local
public interface ResellerEAOLocal {
	public Reseller findByResellerId(int resellerId);

}
