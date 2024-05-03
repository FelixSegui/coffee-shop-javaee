package ics.ejb.tippingSystem;

import java.io.Serializable;
import java.util.Set;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.ForeignKey;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.Table;

@Entity

@NamedQueries({ @NamedQuery(name = "Order.findAll", query = "SELECT o FROM Order o") })

@Table(name="Order")
public class Order implements Serializable {
	
	private int orderId;
	private double tipAmount;
	//private Reseller reseller;
	private Customer customer;
	private Set <Product> products;
	
	
public Order() {
		
	}
	@Id
	@Column(name="OrderId")
public int getOrderId() {
		return orderId;
	}
	public void setOrderId(int orderId) {
		orderId = orderId;
	}
	@ManyToOne(fetch=FetchType.EAGER)
	@JoinColumn(name="CustomerId", referencedColumnName="CustomerId", foreignKey=@ForeignKey(name="Fk_Order_Customer_CustomerId"))
	public Customer getCustomer() {
		return customer;
	}
	public void setCustomer(Customer customer) {
		customer = customer;
	}
	/*@ManyToOne(fetch=FetchType.EAGER)
	@JoinColumn(name="ResellerId", referencedColumnName="ResellerId", foreignKey=@ForeignKey(name="Fk_Order_Reseller_ResellerId"))
	public Reseller getReseller() {
		return reseller;
	}
	public void setReseller(Reseller reseller) {
		reseller = reseller;
	}*/
	@Column(name="TipAmount")
	public double getTipAmount() {
		return tipAmount;
	}
	public void setTipAmount(double tipAmount) {
		tipAmount = tipAmount;
	}
	@ManyToMany(mappedBy="Order", fetch=FetchType.EAGER)
	public Set<Product> getProducts() {
		return products;
	}
	public void setProducts(Set<Product> products) {
		this.products = products;
	}
	
	
	}



