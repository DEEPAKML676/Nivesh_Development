package com.nivesh.command.payment;

import org.springframework.stereotype.Component;

@Component
public class UserSubscriptionPaymentCommand { 
	
	private String buyer_userId;
	private String payment_id;
	private String duration;
	private String purpose;
	private long phone;
	private String email;
	private String amount;

	
	public String getBuyer_userId() {
		return buyer_userId;
	}
	public void setBuyer_userId(String buyer_userId) {
		this.buyer_userId = buyer_userId;
	}
	public String getPayment_id() {
		return payment_id;
	}
	public void setPayment_id(String payment_id) {
		this.payment_id = payment_id;
	}
	public String getDuration() {
		return duration;
	}
	public void setDuration(String duration) {
		this.duration = duration;
	}
	public String getPurpose() {
		return purpose;
	}
	public void setPurpose(String purpose) {
		this.purpose = purpose;
	}
	public long getPhone() {
		return phone;
	}
	public void setPhone(long phone) {
		this.phone = phone;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getAmount() {
		return amount;
	}
	public void setAmount(String amount) {
		this.amount = amount;
	}
	
	
	@Override
	public String toString() {
		return "UserSubscriptionPaymentCommand [buyer_userId=" + buyer_userId + ", payment_id=" + payment_id
				+ ", duration=" + duration + ", purpose=" + purpose + ", phone=" + phone + ", email=" + email
				+ ", amount=" + amount + "]";
	}
	
	
	
	
	
	

}
