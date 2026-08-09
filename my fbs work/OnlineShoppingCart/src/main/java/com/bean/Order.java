package com.bean;

import java.util.Objects;

public class Order {
    private int id;
    private int userId;
    private int productId;
    private double total;
    private String status;
    private String address;
    private String userName; // NEW — for admin view

    public Order() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public int getProductId() { return productId; }
    public void setProductId(int productId) { this.productId = productId; }

    public double getTotal() { return total; }
    public void setTotal(double total) { this.total = total; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }
}
