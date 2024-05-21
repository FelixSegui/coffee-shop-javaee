package ics.ejb.tippingSystem.facade;

import java.util.List;

import ics.ejb.tippingSystem.Customer;
import ics.ejb.tippingSystem.Farm;
import ics.ejb.tippingSystem.Order;
import ics.ejb.tippingSystem.Product;
import ics.ejb.tippingSystem.Reseller;
import jakarta.ejb.Local;

@Local
public interface FacadeLocal {
public Product findByProductId(int ProductId);
public Customer findByCustomerId(int CustomerId);
public Reseller findByResellerId(int resellerId);
public List<Product> findAllProducts();
public Order findByOrderId(int orderId);
public Order createOrder(Order order);
public void updateOrder(Order order);
public void updateFarm(Farm farm);
List<Farm> findAllFarms();
List<Order> findOrdersByCustomerId(int customerId);
List<Order> findTippedOrders();
List<Order> findUntippedOrders();
List<Product> findTopSellingProducts();
List<Reseller> findAllResellers();



}
