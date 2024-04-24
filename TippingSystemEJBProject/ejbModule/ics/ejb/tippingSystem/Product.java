package ics.ejb.tippingSystem;

public class Product implements ProductLocal {

	public int ProductID;
	public String ProductName;
	public double ProductPrice;
	public String ProductInfo;
	public int FarmId;

	public int getProductID() {
		return ProductID;
	}

	public void setProductID(int productID) {
		ProductID = productID;
	}

	public String getProductName() {
		return ProductName;
	}

	public void setProductName(String productName) {
		ProductName = productName;
	}

	public double getProductPrice() {
		return ProductPrice;
	}

	public void setProductPrice(double productPrice) {
		ProductPrice = productPrice;
	}

	public String getProductInfo() {
		return ProductInfo;
	}

	public void setProductInfo(String productInfo) {
		ProductInfo = productInfo;
	}

	public int getFarmId() {
		return FarmId;
	}

	public void setFarmId(int farmId) {
		FarmId = farmId;
	}

	public Product() {
		// TODO Auto-generated constructor stub
	}

}
