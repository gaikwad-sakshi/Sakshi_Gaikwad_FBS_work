package com.serviceImpl;

import com.DAOImpl.AdminDAOImpl;
import com.bean.Admin;
import com.service.AdminService;

public class AdminServiceImpl implements AdminService {

    AdminDAOImpl dao = new AdminDAOImpl();

    @Override
    public Admin loginAdmin(String email, String password) {
        if (email == null || password == null || email.isEmpty() || password.isEmpty()) {
            return null;
        }
        return dao.loginAdmin(email, password);
    }
}
