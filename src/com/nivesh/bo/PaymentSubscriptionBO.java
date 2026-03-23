package com.nivesh.bo;

import java.util.Date;

public class PaymentSubscriptionBO {

	private String buyer_userId;
	private String firstName;
	private String lastName; 
	private String payment_id;
	private String duration;
	private String subscription_duration;
	private String purpose;
	private long phone;
	private String email;
	private String currency;
	private float amount;
	private Date audit_date_time;
	private String subscription;
	private Date payment_date;
	private String audit_action;
	private String active;
	
	public String getBuyer_userId() {
		return buyer_userId;
	}
	public void setBuyer_userId(String buyer_userId) {
		this.buyer_userId = buyer_userId;
	}

	public String getFirstName() {
		return firstName;
	}
	public void setFirstName(String firstName) {
		this.firstName = firstName;
	}
	public String getLastName() {
		return lastName;
	}
	public void setLastName(String lastName) {
		this.lastName = lastName;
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
	
	
	public String getSubscription_duration() {
		return subscription_duration;
	}
	public void setSubscription_duration(String subscription_duration) {
		this.subscription_duration = subscription_duration;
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
	
	
	
	public String getCurrency() {
		return currency;
	}
	public void setCurrency(String currency) {
		this.currency = currency;
	}
	public float getAmount() {
		return amount;
	}
	public void setAmount(float amount) {
		this.amount = amount;
	}
	public Date getAudit_date_time() {
		return audit_date_time;
	}
	public void setAudit_date_time(Date audit_date_time) {
		this.audit_date_time = audit_date_time;
	}
	public String getSubscription() {
		return subscription;
	}
	public void setSubscription(String subscription) {
		this.subscription = subscription;
	}
	public Date getPayment_date() {
		return payment_date;
	}
	public void setPayment_date(Date payment_date) {
		this.payment_date = payment_date;
	}
	public String getAudit_action() {
		return audit_action;
	}
	public void setAudit_action(String audit_action) {
		this.audit_action = audit_action;
	}
	
	
	public String getActive() {
		return active;
	}
	public void setActive(String active) {
		this.active = active;
	}
	@Override
	public String toString() {
		return "PaymentSubscriptionBO [buyer_userId=" + buyer_userId + ", firstName=" + firstName + ", lastName="
				+ lastName + ", payment_id=" + payment_id + ", duration=" + duration + ", subscription_duration="
				+ subscription_duration + ", purpose=" + purpose + ", phone=" + phone + ", email=" + email + ", amount="
				+ amount + ", audit_date_time=" + audit_date_time + ", subscription=" + subscription + ", payment_date="
				+ payment_date + ", audit_action=" + audit_action + ", active=" + active + "]";
	}
	


}
