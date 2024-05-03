package ics.ejb.tippingSystem;

import java.io.Serializable;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="Order")
public class Order implements Serializable {
	
	public int orderId;
	public int customerId;
	public int resellerId;
	public double tipAmount;
	
	@Id
	@Column(name="OrderId")
public int getOrderId() {
		return orderId;
	}
	public void setOrderId(int orderId) {
		orderId = orderId;
	}
	@Column(name="CustomerId")
	public int getCustomerId() {
		return customerId;
	}
	public void setCustomerId(int customerId) {
		customerId = customerId;
	}
	@Column(name="ResellerId")
	public int getResellerId() {
		return resellerId;
	}
	public void setResellerId(int resellerId) {
		resellerId = resellerId;
	}
	@Column(name="TipAmount")
	public double getTipAmount() {
		return tipAmount;
	}
	public void setTipAmount(double tipAmount) {
		tipAmount = tipAmount;
	}

	public Order() {
		
	}
	public Order(int orderId, int customerId, int resellerId, double tipAmount) {
		super();
		orderId = orderId;
		customerId = customerId;
		resellerId = resellerId;
		tipAmount = tipAmount;
	}


}
