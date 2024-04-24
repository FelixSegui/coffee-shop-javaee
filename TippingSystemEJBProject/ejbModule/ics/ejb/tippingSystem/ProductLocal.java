package ics.ejb.tippingSystem;

import jakarta.ejb.Local;

@Local
public interface ProductLocal {
	public String getProductName();

	public void setProductName(String productName);

	public double getProductPrice();

	public void setProductPrice(double productPrice);

	public String getProductInfo();

	public void setProductInfo(String productInfo);

	public int getFarmId();

	public void setFarmId(int farmId);

	public int getProductID();

	public void setProductID(int productID);

}
