package ics.ejb.tippingSystem;

import java.io.Serializable;
import java.util.Set;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.ForeignKey;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.JoinTable;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;

@Entity
//named query

@NamedQueries({ @NamedQuery(name = "Product.findAll", query = "SELECT p FROM Product p") })

@Table(name="Product")
public class Product implements Serializable {

	private int productID;
	private String productName;
	private double ProductPrice;
	private String ProductInfo;
	private Farm farm;
	private Set <Order> orders;

public Product() {
		
	}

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
	@OneToOne(mappedBy="Product", fetch=FetchType.EAGER, optional = false) 
	@Column(name="FarmId")
	public Farm getFarm() {
		return farm;
	}

	public void setFarm(Farm farm) {
		farm = farm;
	}

@ManyToMany 
@JoinTable(name="OrderProduct", 
joinColumns=
@JoinColumn(name="ProductId", referencedColumnName="ProductId"),
inverseJoinColumns=
@JoinColumn(name="OrderId", referencedColumnName="OrderId"))
	public Set<Order> getOrders() {
		return orders;
	}

	public void setOrders(Set<Order> orders) {
		this.orders = orders;
	}



	

	
}
