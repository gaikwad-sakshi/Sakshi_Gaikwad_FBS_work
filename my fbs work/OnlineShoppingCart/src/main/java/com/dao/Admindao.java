package com.dao;

import com.bean.Admin;

public interface Admindao {
    Admin loginAdmin(String email, String password);
}
