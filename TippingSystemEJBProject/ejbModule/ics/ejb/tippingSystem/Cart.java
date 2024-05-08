package ics.ejb.tippingSystem;

import java.util.HashMap;
import java.util.Map;
import java.util.Set;

public class Cart {
    private Map<Product, Integer> products = new HashMap<>();

    public void addProduct(Product product, int quantity) {
        products.merge(product, quantity, Integer::sum);
    }

    public void removeProduct(Product product) {
        products.remove(product);
    }

    public void setProductQuantity(Product product, int quantity) {
        if (quantity > 0) {
            products.put(product, quantity);
        } else {
            removeProduct(product);
        }
    }

    public int getProductQuantity(Product product) {
        return products.getOrDefault(product, 0);
    }

    public Set<Product> getProducts() {
        return products.keySet();
    }

    public double getTotalCost() {
        return products.entrySet().stream()
                       .mapToDouble(e -> e.getKey().getProductPrice() * e.getValue())
                       .sum();
    }

    public Map<Product, Integer> getProductsInCart() {
        return products;
    }

    public boolean isEmpty() {
        return products.isEmpty();
    }

    public void clear() {
        products.clear();
    }
}
