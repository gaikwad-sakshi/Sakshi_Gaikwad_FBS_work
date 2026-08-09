package com.serviceImpl;
import com.dao.CartDAO;
import java.util.List;

import com.DAOImpl.CartDAOImpl;
import com.bean.Cart;
import com.service.CartService;

public class CartServiceImpl implements CartService {

	CartDAO dao = new CartDAOImpl();
	
	public boolean addToCart(Cart c) {
		if(c.getQuantity() <=0) {
		return false;
		}
		return dao.addToCart(c);
	}

	
	public boolean removeFromCart(int id) {
		if(id <= 0) {
		return false;
		}
		return dao.removeFromCart(id);
	}

	
	public List<Cart> getCartByUser(int userId) {
		return dao.getCartByUser(userId);
		
	}

}
