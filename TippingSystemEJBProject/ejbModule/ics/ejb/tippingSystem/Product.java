package ics.ejb.tippingSystem;

import java.io.Serializable;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="Product")
public class Product implements Serializable {

	public int productID;
	public String productName;
	public double ProductPrice;
	public String ProductInfo;
	public Farm farmId;
//orderproduct??
	
	@Id
	@Column(name="ProductId")
	public int getProductID() {
		return productID;
	}

	public void setProductID(int productID) {
		productID = productID;
	}
	
	@Column(name="ProductName")
	public String getProductName() {
		return productName;
	}

	public void setProductName(String productName) {
		productName = productName;
	}
	
	@Column(name="ProductPrice")
	public double getProductPrice() {
		return ProductPrice;
	}

	public void setProductPrice(double productPrice) {
		ProductPrice = productPrice;
	}
	
	@Column(name="ProductInfo")
	public String getProductInfo() {
		return ProductInfo;
	}

	public void setProductInfo(String productInfo) {
		ProductInfo = productInfo;
	}
	
	@Column(name="FarmId")
	public Farm getFarmId() {
		return farmId;
	}

	public void setFarmId(int farmId) {
		farmId = farmId;
	}

	public Product() {
		
	}

	public Product(int productID, String productName, double productPrice, String productInfo, Farm farmId) {
		super();
		productID = productID;
		productName = productName;
		ProductPrice = productPrice;
		ProductInfo = productInfo;
		farmId = farmId;
	}

}
