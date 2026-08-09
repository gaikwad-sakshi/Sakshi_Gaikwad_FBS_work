package com.bean;

import java.util.Objects;

public class Payment {
	private int userId;
    private String cardNo;
    private String cvv;
    private String expiry;
    private double amount;
    
    public Payment() {
    	
    }

	public Payment(int userId, String cardNo, String cvv, String expiry, double amount) {
		super();
		this.userId = userId;
		this.cardNo = cardNo;
		this.cvv = cvv;
		this.expiry = expiry;
		this.amount = amount;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getCardNo() {
		return cardNo;
	}

	public void setCardNo(String cardNo) {
		this.cardNo = cardNo;
	}

	public String getCvv() {
		return cvv;
	}

	public void setCvv(String cvv) {
		this.cvv = cvv;
	}

	public String getExpiry() {
		return expiry;
	}

	public void setExpiry(String expiry) {
		this.expiry = expiry;
	}

	public double getAmount() {
		return amount;
	}

	public void setAmount(double amount) {
		this.amount = amount;
	}

	@Override
	public int hashCode() {
		return Objects.hash(amount, cardNo, cvv, expiry, userId);
	}

	@Override
	public boolean equals(Object obj) {
		if (this == obj)
			return true;
		if (obj == null)
			return false;
		if (getClass() != obj.getClass())
			return false;
		Payment other = (Payment) obj;
		return Double.doubleToLongBits(amount) == Double.doubleToLongBits(other.amount)
				&& Objects.equals(cardNo, other.cardNo) && Objects.equals(cvv, other.cvv)
				&& Objects.equals(expiry, other.expiry) && userId == other.userId;
	}

	@Override
	public String toString() {
		return "Payment [userId=" + userId + ", cardNo=" + cardNo + ", cvv=" + cvv + ", expiry=" + expiry + ", amount="
				+ amount + "]";
	}
    
}
