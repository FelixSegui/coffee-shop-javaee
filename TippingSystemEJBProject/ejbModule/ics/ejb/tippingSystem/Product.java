package ics.ejb.tippingSystem;

import java.io.Serializable;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="Product")
public class Product implements Serializable {

	public int ProductID;
	public String ProductName;
	public double ProductPrice;
	public String ProductInfo;
	public int FarmId;

	@Id
	@Column(name="ProductId")
	public int getProductID() {
		return ProductID;
	}

	public void setProductID(int productID) {
		ProductID = productID;
	}
	
	@Column(name="ProductName")
	public String getProductName() {
		return ProductName;
	}

	public void setProductName(String productName) {
		ProductName = productName;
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
