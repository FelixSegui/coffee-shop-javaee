package ics.ejb.tippingSystem;

import java.io.Serializable;
import java.util.Set;

import jakarta.persistence.CascadeType;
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
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;

@Entity

@NamedQueries({ @NamedQuery(name = "Order.findAll", query = "SELECT o FROM Order o"),
		@NamedQuery(name = "Order.findOrderById", query = "SELECT o FROM Order o WHERE o.orderId = :orderId"),
		@NamedQuery(name = "Order.findOrderByCustomerId", query = "SELECT o FROM Order o WHERE o.customer.customerId = :customerId") })

@Table(name = "[Order]")
public class Order implements Serializable {

	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "OrderId")
	private int orderId;

	@Column(name = "TipAmount")
	private double tipAmount;

	@ManyToOne(fetch = FetchType.EAGER, optional = false)
	@JoinColumn(name = "CustomerId", referencedColumnName = "CustomerId")
	private Customer customer;

	@ManyToOne(fetch = FetchType.EAGER)
	@JoinColumn(name = "ResellerId", referencedColumnName = "ResellerId", foreignKey = @ForeignKey(name = "Fk_Order_Reseller_ResellerId"))
	private Reseller reseller;

	@OneToMany(mappedBy = "order", fetch = FetchType.EAGER, cascade = CascadeType.ALL)
	private Set<OrderProduct> orderProducts;

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}

	public double getTipAmount() {
		return tipAmount;
	}

	public void setTipAmount(double tipAmount) {
		this.tipAmount = tipAmount;
	}

	public Customer getCustomer() {
		return customer;
	}

	public void setCustomer(Customer customer) {
		this.customer = customer;
	}

	public Reseller getReseller() {
		return reseller;
	}

	public void setReseller(Reseller reseller) {
		this.reseller = reseller;
	}

	public Set<OrderProduct> getOrderProducts() {
		return orderProducts;
	}

	public void setOrderProducts(Set<OrderProduct> orderProducts) {
		this.orderProducts = orderProducts;
	}
	
	public void distributeTip(double tipAmount) {
	    this.setTipAmount(tipAmount);
	    double individualTip = tipAmount / this.orderProducts.size();
	    for (OrderProduct op : this.orderProducts) {
	        op.setTipAmount(individualTip);
	    }
	}
	
	public double getTotalCost() {
	    double totalCost = 0;
	    if (orderProducts != null) {
	        for (OrderProduct op : orderProducts) {
	            totalCost += op.getProduct().getProductPrice() * op.getQuantity();
	        }
	    }
	    return totalCost;
	}



}
