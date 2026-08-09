package com.service;

import java.util.List;

import com.bean.User;

public interface UserService {
boolean registerUser(User user);
User loginUser(String email,String password);
List<User> getAllUser();
}
