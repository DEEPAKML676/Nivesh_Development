package com.nivesh.command.dashboard;

public class CommentCommand {
	private String login_id;
	private String url;
	private int sc_code;
	private String comment;
	
	
	public String getUrl() {
		return url;
	}
	public void setUrl(String url) {
		this.url = url;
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
	
	public int getSc_code() {
		return sc_code;
	}
	public void setSc_code(int sc_code) {
		this.sc_code = sc_code;
	}
	
	
	@Override
	public String toString() {
		return "CommentCommand [login_id=" + login_id + ", url=" + url + ", sc_code=" + sc_code + ", comment=" + comment
				+ "]";
	}
	
	
	
}
