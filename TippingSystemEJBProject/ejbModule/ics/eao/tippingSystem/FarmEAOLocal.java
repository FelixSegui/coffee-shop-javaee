package ics.eao.tippingSystem;

import java.util.List;

import ics.ejb.tippingSystem.Farm;
import jakarta.ejb.Local;

@Local
public interface FarmEAOLocal {
	
	public List<Farm> findAllFarms();
	
	public void updateFarm(Farm farm);

}
