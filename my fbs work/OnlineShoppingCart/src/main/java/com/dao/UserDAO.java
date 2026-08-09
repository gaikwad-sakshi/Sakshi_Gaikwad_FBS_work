package com.dao;

import java.util.List;

import com.bean.User;

public interface UserDAO {
boolean registerUser(User user);
User loginUser(String email,String password);
List<User> getAllUsers();
}
