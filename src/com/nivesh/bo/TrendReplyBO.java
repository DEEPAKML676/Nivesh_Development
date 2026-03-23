package com.nivesh.bo;

public class TrendReplyBO {
	
	private int reply_id;
	private int comment_id;
	private String login_id;
	private String reply;
	private String audit_date_time;
	
	
	public int getReply_id() {
		return reply_id;
	}
	public void setReply_id(int reply_id) {
		this.reply_id = reply_id;
	}
	public int getComment_id() {
		return comment_id;
	}
	public void setComment_id(int comment_id) {
		this.comment_id = comment_id;
	}
	public String getLogin_id() {
		return login_id;
	}
	public void setLogin_id(String login_id) {
		this.login_id = login_id;
	}
	public String getReply() {
		return reply;
	}
	public void setReply(String reply) {
		this.reply = reply;
	}
	public String getAudit_date_time() {
		return audit_date_time;
	}
	public void setAudit_date_time(String audit_date_time) {
		this.audit_date_time = audit_date_time;
	}
	
	
	@Override
	public String toString() {
		return "TrendReplyBO [reply_id=" + reply_id + ", comment_id=" + comment_id + ", login_id=" + login_id
				+ ", reply=" + reply + ", audit_date_time=" + audit_date_time + "]";
	}
	
	

}
