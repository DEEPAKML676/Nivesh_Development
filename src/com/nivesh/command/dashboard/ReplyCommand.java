package com.nivesh.command.dashboard;

public class ReplyCommand {
	
	private int comment_id;
	private String login_id;
	private String reply;
	private String url;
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
	public String getUrl() {
		return url;
	}
	public void setUrl(String url) {
		this.url = url;
	}
	@Override
	public String toString() {
		return "ReplyCommand [comment_id=" + comment_id + ", login_id=" + login_id + ", reply=" + reply + ", url=" + url
				+ "]";
	}
	
	
}
