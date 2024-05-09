package ics.ejb.tippingSystem;

import java.io.Serializable;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;

@Entity
@NamedQueries({ @NamedQuery(name = "Farm.findAll", query = "SELECT f FROM Farm f") })
@Table(name="Farm")
public class Farm implements Serializable{
private int farmId;
private String farmName;
private String farmAddress;
//private double totalTip; //string eller boolean?
private Product product;

@Id
@Column(name="FarmId")
public int getFarmId() {
	return farmId;
}

public void setFarmId(int farmId) {
	this.farmId = farmId;
}
@Column(name="FarmName")
public String getFarmName() {
	return farmName;
}

public void setFarmName(String farmName) {
	this.farmName = farmName;
}
@Column(name="FarmAddress")
public String getFarmAddress() {
	return farmAddress;
}

public void setFarmAddress(String farmAddress) {
	this.farmAddress = farmAddress;
}
/*
@Column(name="TotalTip")
public double getTotalTip() {
	return totalTip;
}

public void setTotalTip(double totalTip) {
	this.totalTip = totalTip;
}*/

@OneToOne(mappedBy="farm", fetch=FetchType.EAGER)
public Product getProduct() {
	return product;
}

public void setProduct(Product product) {
	this.product = product;
}
}
