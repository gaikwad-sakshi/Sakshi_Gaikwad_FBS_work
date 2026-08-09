package com.bean;

import java.util.Objects;

public class Cart {

    private int id;
    private int userId;
    private int productId;
    private int quantity;

    
    private String productName;
    private double price;

    public Cart() {
    }

    public Cart(int id, int userId, int productId, int quantity) {
        this.id = id;
        this.userId = userId;
        this.productId = productId;
        this.quantity = quantity;
    }

    

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getProductId() {
        return productId;
    }

    public void setProductId(int productId) {
        this.productId = productId;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    
    public int hashCode() {
        return Objects.hash(id, productId, quantity, userId);
    }

    
    public boolean equals(Object obj) {
        if (this == obj)
            return true;
        if (obj == null)
            return false;
        if (getClass() != obj.getClass())
            return false;

        Cart other = (Cart) obj;

        return id == other.id &&
               productId == other.productId &&
               quantity == other.quantity &&
               userId == other.userId;
    }

    
    public String toString() {
        return "Cart [id=" + id + ", userId=" + userId + ", productId=" + productId +
               ", quantity=" + quantity + ", productName=" + productName +
               ", price=" + price + "]";
    }
}