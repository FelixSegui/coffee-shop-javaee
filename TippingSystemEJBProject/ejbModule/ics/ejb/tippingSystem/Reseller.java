package ics.ejb.tippingSystem;

import java.util.Set;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;

@Entity

@NamedQueries({ @NamedQuery(name = "Reseller.findAll", query = "SELECT r FROM Reseller r") })

@Table(name="Reseller")

public class Reseller {
	
	private int resellerId;
	private String resellerName;
	private String resellerAddress;
	private Set <Order> orders;
	
	@Id
	@Column(name="ResellerId")
	public int getResellerId() {
		return resellerId;
	}

	public void setResellerId(int resellerId) {
		this.resellerId = resellerId;
	}
	
	@Column(name="ResellerName")
	public String getResellerName() {
		return resellerName;
	}
	
	public void setResellerName(String resellerName) {
		this.resellerName = resellerName;
	}
	
	@Column(name="ResellerAddress")
	public String getResellerAddress() {
		return resellerAddress;
	}
	
	public void setResellerAddress(String resellerAddress) {
		this.resellerAddress = resellerAddress;
	}
	
	@OneToMany(mappedBy="reseller", fetch=FetchType.EAGER)
	public Set<Order> getOrders() {
		return orders;
	}
	
	public void setOrders(Set<Order> orders) {
		this.orders = orders;
	}
	
	


}
