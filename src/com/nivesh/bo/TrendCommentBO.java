package com.nivesh.bo;

import java.util.List;

public class TrendCommentBO {
	
	private int comment_id;
	private int sc_code;
	private String login_id;
	private String comment;
	private String status;
	private String audit_action;
	private String audit_date_time;
	private List<TrendReplyBO> replyList;
	
	public int getComment_id() {
		return comment_id;
	}
	public void setComment_id(int comment_id) {
		this.comment_id = comment_id;
	}
	public int getSc_code() {
		return sc_code;
	}
	public void setSc_code(int sc_code) {
		this.sc_code = sc_code;
	}
	public String getLogin_id() {
		return login_id;
	}
	public void setLogin_id(String login_id) {
		this.login_id = login_id;
	}
	public String getComment() {
		return comment;
	}
	public void setComment(String comment) {
		this.comment = comment;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public String getAudit_action() {
		return audit_action;
	}
	public void setAudit_action(String audit_action) {
		this.audit_action = audit_action;
	}
	public String getAudit_date_time() {
		return audit_date_time;
	}
	public void setAudit_date_time(String audit_date_time) {
		this.audit_date_time = audit_date_time;
	}
	
	
	
	public List<TrendReplyBO> getReplyList() {
		return replyList;
	}
	public void setReplyList(List<TrendReplyBO> replyList) {
		this.replyList = replyList;
	}
	
	
	@Override
	public String toString() {
		return "TrendCommentBO [comment_id=" + comment_id + ", sc_code=" + sc_code + ", login_id=" + login_id
				+ ", comment=" + comment + ", status=" + status + ", audit_action=" + audit_action
				+ ", audit_date_time=" + audit_date_time + ", replyList=" + replyList + "]";
	}
	
	
		
}
