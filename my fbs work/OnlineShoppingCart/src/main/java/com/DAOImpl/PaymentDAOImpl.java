package com.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.aspect.provider.DBConnection;
import com.bean.Payment;
import com.dao.PaymentDAO;

public class PaymentDAOImpl implements PaymentDAO {

	
	public boolean makePayment(Payment p) {
		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement("insert into payments(user_id,card_no,cvv,expiry,amount) values(?,?,?,?,?)");
			
			ps.setInt(1, p.getUserId());
			ps.setString(2, p.getCardNo());
            ps.setString(3, p.getCvv());
            ps.setString(4, p.getExpiry());
            ps.setDouble(5, p.getAmount());

            return ps.executeUpdate() > 0;
		}catch(Exception e) {
			e.printStackTrace();
		}
		return false;
	}

}
