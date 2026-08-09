package com.serviceImpl;

import java.util.List;

import com.DAOImpl.UserDAOImpl;
import com.bean.User;
import com.service.UserService;
import com.dao.UserDAO;
public class UserServiceImpl implements UserService {

	UserDAO dao = new UserDAOImpl();
	@Override
	public boolean registerUser(User user) {
		if(user.getName()==null || user.getEmail()==null || user.getPassword()==null) {
			return false;
		}
		return dao.registerUser(user);
	}

	@Override
	public User loginUser(String email, String password) {
		if(email.isEmpty() || password.isEmpty()) {
			return null;
		}
		return dao.loginUser(email,password);
	}

	@Override
	public List<User> getAllUser() {
		return dao.getAllUsers();
	}

}
