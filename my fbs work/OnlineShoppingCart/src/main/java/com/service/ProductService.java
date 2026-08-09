package com.service;

import java.util.List;

import com.bean.Product;

public interface ProductService {
	
boolean addProduct(Product p);
boolean updateProduct(Product p);
boolean deleteProduct(int id);
List<Product> getAllProducts();

}
