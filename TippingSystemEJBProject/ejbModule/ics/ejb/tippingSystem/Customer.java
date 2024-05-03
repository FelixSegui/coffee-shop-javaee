package ics.ejb.tippingSystem;

import java.io.Serializable;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EntityListeners;
import jakarta.persistence.Id;
import jakarta.persistence.PostLoad;
import jakarta.persistence.Table;

@Entity

@Table(name = "Customer")

public class Customer implements Serializable {

	private int customerId;
	private String customerName;
	private String customerEmail;

	@Id
	@Column(name = "customerId")
	public int getCustomerId() {
		return customerId;
	}

	public void setCustomerId(int customerId) {
		this.customerId = customerId;
	}

	@Column(name = "customerName")
	public String getCustomerName() {
		return customerName;
	}

	public void setCustomerName(String customerName) {
		this.customerName = customerName;
	}

	@Column(name = "customerEmail")

	public String getCustomerEmail() {
		return customerEmail;
	}

	public void setCustomerEmail(String customerEmail) {
		this.customerEmail = customerEmail;
	}

	@PostLoad
	public void logOperation() {
		System.out.println("@postLoad on id " + this.getCustomerId() + " name " + this.getCustomerName() + " email "
				+ this.getCustomerEmail());

	}

}
