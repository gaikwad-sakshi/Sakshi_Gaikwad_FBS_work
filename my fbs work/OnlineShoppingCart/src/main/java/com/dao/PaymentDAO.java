package com.dao;

import com.bean.Payment;

public interface PaymentDAO {
    boolean makePayment(Payment p);
}