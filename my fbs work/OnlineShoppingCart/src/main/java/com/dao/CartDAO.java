package com.dao;

import java.util.List;

import com.bean.Cart;

public interface CartDAO {
boolean addToCart(Cart c);
boolean removeFromCart(int id);
List<Cart> getCartByUser(int userId);
}
