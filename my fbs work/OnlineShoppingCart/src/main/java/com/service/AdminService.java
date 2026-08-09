package com.service;

import com.bean.Admin;

public interface AdminService {
    Admin loginAdmin(String email, String password);
}
