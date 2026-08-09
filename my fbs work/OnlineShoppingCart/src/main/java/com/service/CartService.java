package com.service;

import java.util.List;

import com.bean.Cart;

public interface CartService {
	
	boolean addToCart(Cart c);
	boolean removeFromCart(int id);
	List<Cart> getCartByUser(int userId);
	
}
