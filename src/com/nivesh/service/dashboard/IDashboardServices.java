package com.nivesh.service.dashboard;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import com.nivesh.bo.AccuracyBO;
import com.nivesh.bo.TrendCommentBO;
import com.nivesh.command.dashboard.CommentCommand;
import com.nivesh.command.dashboard.ContactUsCommand;
import com.nivesh.command.dashboard.ReplyCommand;

public interface IDashboardServices {

	 public List<Integer> getPrice();

	public int contactUs(ContactUsCommand contactUsCommand);

	public int calculatePrice(List<String> priceSelection);

	public int submitFeedback(String name, String email, String category, String message);
	
	public int forgotPassword(String username,String email);

	public int changePassword(String username, String old_password, String new_password);
    
	public List<AccuracyBO> getaccuracyList();

	public String trendComment(CommentCommand commentCommand);
	
	public List<TrendCommentBO> gettrendComment(int sc_code);

	public String trendReply(ReplyCommand replyCommand);

}
