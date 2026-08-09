package com.service;

import com.bean.Payment;

public interface PaymentService {
    boolean makePayment(Payment p);
}