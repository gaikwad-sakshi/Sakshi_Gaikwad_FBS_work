package com.serviceImpl;

import com.DAOImpl.PaymentDAOImpl;
import com.bean.Payment;
import com.service.PaymentService;
import com.dao.PaymentDAO;

public class PaymentServiceImpl implements PaymentService {

    PaymentDAO dao = new PaymentDAOImpl();

    public boolean makePayment(Payment p) {
        // FIX: strip spaces before checking length (card stored as "1234 5678..." = 19 chars)
        String cardDigits = p.getCardNo() != null ? p.getCardNo().replace(" ", "") : "";
        String cvv = p.getCvv() != null ? p.getCvv() : "";

        if (cardDigits.length() != 16 || cvv.length() != 3) {
            System.out.println("Payment blocked: card=" + cardDigits.length() + " cvv=" + cvv.length());
            return false;
        }
        if (p.getAmount() <= 0) return false;

        return dao.makePayment(p);
    }
}
