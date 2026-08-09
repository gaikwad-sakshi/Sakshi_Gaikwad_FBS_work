package com.bean;

import java.util.Objects;

public class Product {
private int id;
private String name;
private String description;
private double price;
private int quantity;
private String imageUrl;   

public Product() {
}
public Product(int id, String name, String description, double price, int quantity) {
	
	this.id = id;
	this.name = name;
	this.description = description;
	this.price = price;
	this.quantity = quantity;
}
public int getId() {
	return id;
}
public void setId(int id) {
	this.id = id;
}
public String getName() {
	return name;
}
public void setName(String name) {
	this.name = name;
}
public String getDescription() {
	return description;
}
public void setDescription(String description) {
	this.description = description;
}
public double getPrice() {
	return price;
}
public void setPrice(double price) {
	this.price = price;
}
public int getQuantity() {
	return quantity;
}
public void setQuantity(int quantity) {
	this.quantity = quantity;
}

// ← NEW GETTER & SETTER
public String getImageUrl() {
	return imageUrl;
}
public void setImageUrl(String imageUrl) {
	this.imageUrl = imageUrl;
}

@Override
public int hashCode() {
	return Objects.hash(description, id, name, price, quantity);
}
@Override
public boolean equals(Object obj) {
	if (this == obj)
		return true;
	if (obj == null)
		return false;
	if (getClass() != obj.getClass())
		return false;
	Product other = (Product) obj;
	return Objects.equals(description, other.description) && id == other.id && Objects.equals(name, other.name)
			&& Double.doubleToLongBits(price) == Double.doubleToLongBits(other.price) && quantity == other.quantity;
}
@Override
public String toString() {
	return "Product [id=" + id + ", name=" + name + ", description=" + description + ", price=" + price + ", quantity="
			+ quantity + "]";
}


}
