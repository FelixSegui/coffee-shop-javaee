package ics.ejb.tippingSystem;

import java.io.Serializable;
import java.util.Set;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.ForeignKey;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.Table;

@Entity

@NamedQueries({ @NamedQuery(name = "Order.findAll", query = "SELECT o FROM Order o"),
		@NamedQuery(name = "Order.findOrderById", query = "SELECT o FROM Order o WHERE o.orderId = :orderId"),
		@NamedQuery(name = "Order.findOrderByCustomerId", query = "SELECT o FROM Order o WHERE o.customer.customerId = :customerId") })


@Table(name = "[Order]")
public class Order implements Serializable {
	
	 private static final long serialVersionUID = 1L;

	private int orderId;
	private double tipAmount;
	private Reseller reseller;
	private Customer customer;
	private Set<Product> products;

	public Order() {

	}

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "OrderId")
	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}


	@ManyToOne(fetch = FetchType.EAGER, optional = false)
	@JoinColumn(name = "CustomerId", referencedColumnName = "CustomerId")

	public Customer getCustomer() {
		return customer;
	}

	public void setCustomer(Customer customer) {
		this.customer = customer;
	}

	@ManyToOne(fetch = FetchType.EAGER)
	@JoinColumn(name = "ResellerId", referencedColumnName = "ResellerId", foreignKey = @ForeignKey(name = "Fk_Order_Reseller_ResellerId"))
	public Reseller getReseller() {
		return reseller;
	}

	public void setReseller(Reseller reseller) {
		this.reseller = reseller;
	}


	@Column(name = "TipAmount")
	public double getTipAmount() {
		return tipAmount;
	}

	public void setTipAmount(double tipAmount) {
		this.tipAmount = tipAmount;

	}

	
	@ManyToMany(mappedBy="orders", fetch=FetchType.EAGER)

	public Set<Product> getProducts() {
		return products;
	}

	public void setProducts(Set<Product> products) {
		this.products = products;
	}

}
