package com.nivesh.dao.dashboard;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;

import org.springframework.dao.DataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.ResultSetExtractor;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.core.namedparam.BeanPropertySqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.jdbc.core.namedparam.SqlParameterSource;

import com.nivesh.bo.AccuracyBO;
import com.nivesh.bo.ContactUsBO;
import com.nivesh.bo.CustomPriceBO;
import com.nivesh.bo.EmailBO;
import com.nivesh.bo.TrendCommentBO;
import com.nivesh.bo.TrendReplyBO;
import com.nivesh.bo.UserLogBO;
import com.nivesh.dao.GraphSqlConstant;
import com.nivesh.dao.LoginSqlConstants;
import com.nivesh.dao.SecuritySqlConstants;
import com.nivesh.dao.SignupSqlConstants;
import com.nivesh.util.ApplicationConstant;

public class DBDashboardDaoImpl implements IDBDashboardDao{
	private JdbcTemplate jdbcTemplate;
	private NamedParameterJdbcTemplate npjt;
	public DBDashboardDaoImpl(JdbcTemplate jdbcTemplate, NamedParameterJdbcTemplate npjt) {
		this.jdbcTemplate = jdbcTemplate;
		this.npjt = npjt;
	}
	@Override
	public void update() {
		// TODO Auto-generated method stub

	}
	@Override
	public List find() {
		// TODO Auto-generated method stub
		return null;
	}
	@Override
	public int delete(String pk) {
		// TODO Auto-generated method stub
		return 0;
	}

	@Override
	public int create(Object object) {
		// TODO Auto-generated method stub
		return 0;
	}
	@Override
	public void delete() {
		// TODO Auto-generated method stub

	}




	@Override
	public List<Integer> getPriceDao() {
		return jdbcTemplate.query(SecuritySqlConstants.SQL_GETALL_PRICE,new SearchResultSetExtractor());
	}
	public class SearchResultSetExtractor implements ResultSetExtractor<List<Integer>> {
		@Override
		public List<Integer> extractData(ResultSet rs) throws SQLException, DataAccessException {
			List<Integer>  price = new LinkedList<>();
			while (rs.next()) {
				price.add(rs.getInt(2));
			}
			return price;
		}
	}



	@Override
	public int contactUs(ContactUsBO contactUsBO) {
		SqlParameterSource paramSource=new BeanPropertySqlParameterSource(contactUsBO);
		return npjt.update(SecuritySqlConstants.SQL_INSERT_CONTACTUS, paramSource);
	}



//hello 
	@Override
	public List<CustomPriceBO> getCustomPrice() {
		return jdbcTemplate.query(SecuritySqlConstants.SQL_GETCUSTOM_PRICE,new SearchResultSetExtractorPrice());
	}
	public class SearchResultSetExtractorPrice implements ResultSetExtractor<List<CustomPriceBO>> {
		@Override
		public List<CustomPriceBO> extractData(ResultSet rs) throws SQLException, DataAccessException {
			List<CustomPriceBO>  list = new LinkedList<>();
			while (rs.next()) {
				CustomPriceBO customPriceBO = new CustomPriceBO();
				customPriceBO.setDuration(rs.getString(1));
				customPriceBO.setPrice(rs.getInt(2));

				list.add(customPriceBO);
			}
			return list;
		}
	}



	@Override
	public List<Map<String,Object>> forgotPassword(UserLogBO userLogBO) {
		List  infoList=jdbcTemplate.queryForList(LoginSqlConstants.SQL_FORGOT_PASSWORD,new Object[]{userLogBO.getUname()});
		return infoList;
	}



	@Override
	public int changePassword(String username, String old_password, String new_password) {
		int i=jdbcTemplate.queryForInt(LoginSqlConstants.SQL_CHECK_OLDPASSWORD, new Object[]{username,old_password});
		if (i==1) {
			return jdbcTemplate.update(LoginSqlConstants.SQL_CHANGE_PASSWORD, new Object[]{new_password,username});
		} else {
			return 2;
		}
	}




	@Override
	public EmailBO getSenderEmailId() {
		return jdbcTemplate.query(LoginSqlConstants.SQL_GETSENDER_IDPASS,new Object[]{ApplicationConstant.SENDER_MAIL_CODE},new SearchResultSetExtractorSenderIdPass());
		}
		public class SearchResultSetExtractorSenderIdPass implements ResultSetExtractor<EmailBO> {
			@Override
			public EmailBO extractData(ResultSet rs) throws SQLException, DataAccessException {
				EmailBO emailBO = new EmailBO();
				while (rs.next()) {
				emailBO.setSenderEmailId(rs.getString(1));
				emailBO.setSenderPassword(rs.getString(2));
				}
				return emailBO;
			}
	}




		@Override
		public String getReciverMailID() {
			return jdbcTemplate.queryForObject(LoginSqlConstants.SQL_GETRECIVER_EMAIL, new Object[]{ApplicationConstant.RECIVER_MAIL_CODE}, String.class);
		}
		@Override
		public List<AccuracyBO> getAccuracyList() {
			return jdbcTemplate.query(LoginSqlConstants.SQL_ACCURACY_PATTERN,new AccuracyResultSetExtractor());
		}
		public class AccuracyResultSetExtractor implements ResultSetExtractor<List<AccuracyBO>> {
			@Override
			public List<AccuracyBO> extractData(ResultSet rs) throws SQLException, DataAccessException {
				AccuracyBO bo=null;
				List<AccuracyBO> accList = new ArrayList<AccuracyBO>();
				while (rs.next()) {
					bo=new AccuracyBO();
					bo.setPatternName(rs.getString(1));
					bo.setSuggestion(rs.getString(2));
					bo.setWeeks(rs.getString(3));
					bo.setTotalCompanies(rs.getInt(4));
					bo.setAccuracy(rs.getString(5));
					bo.setCommulative_accuracy_15Days(rs.getString(6));
					bo.setAccdate(rs.getDate(7));
					
				accList.add(bo);	
				}
				return accList;
			}
	}



		@Override
		public int insertComment(TrendCommentBO trendCommentBO) {
			
			int a= jdbcTemplate.update(GraphSqlConstant.INSERT_INTO_niv_comment, new Object[] {trendCommentBO.getSc_code(),
					  trendCommentBO.getLogin_id(),trendCommentBO.getComment(),trendCommentBO.getStatus(),trendCommentBO.getAudit_action(),trendCommentBO.getAudit_date_time() });
			
			 return a ;
		}
		
			@Override
		public List<TrendCommentBO> getComment(int sc_code) {
				
				return jdbcTemplate.query(GraphSqlConstant.SQL_GET_COMMENT,new Object[]{sc_code},new CommentResultSetExtractor());
			}
			
			
			public class CommentResultSetExtractor implements ResultSetExtractor<List<TrendCommentBO>> {
				@Override
				public List<TrendCommentBO> extractData(ResultSet rs) throws SQLException, DataAccessException {
					
				TrendCommentBO trendCommentBO=null;
				List<TrendCommentBO> list = new ArrayList<TrendCommentBO>();
				while (rs.next()) {
					trendCommentBO=new TrendCommentBO();
					trendCommentBO.setComment_id(rs.getInt(1));
					trendCommentBO.setSc_code(rs.getInt(2));
					trendCommentBO.setLogin_id(rs.getString(3));
					trendCommentBO.setComment(rs.getString(4));
					trendCommentBO.setStatus(rs.getString(5));
					trendCommentBO.setAudit_action(rs.getString(6));	     
					trendCommentBO.setAudit_date_time(rs.getString(7));
					trendCommentBO.setReplyList(getReply(rs.getInt(1)));
					
				list.add(trendCommentBO);	
				}
				
				
				return list;
				}
			}



			@Override
			public int insertReply(TrendReplyBO trendReplyBO) {
				
				int a= jdbcTemplate.update(GraphSqlConstant.INSERT_INTO_niv_reply, new Object[] {trendReplyBO.getComment_id(),
						  trendReplyBO.getLogin_id(),trendReplyBO.getReply(),trendReplyBO.getAudit_date_time() });
				
				 return a ;
				
			
			}
			
			
			@Override
			public List<TrendReplyBO> getReply(int comment_id) {
					
					return jdbcTemplate.query(GraphSqlConstant.SQL_GET_REPLY,new Object[]{comment_id},new ReplyResultSetExtractor());
				}
				
				
				public class ReplyResultSetExtractor implements ResultSetExtractor<List<TrendReplyBO>> {
					@Override
					public List<TrendReplyBO> extractData(ResultSet rs) throws SQLException, DataAccessException {
						
					TrendReplyBO trendReplyBO=null;
					List<TrendReplyBO> list = new ArrayList<TrendReplyBO>();
					while (rs.next()) {
						trendReplyBO=new TrendReplyBO();
						trendReplyBO.setReply_id(rs.getInt(1));
						trendReplyBO.setComment_id(rs.getInt(2));
						trendReplyBO.setLogin_id(rs.getString(3));
						trendReplyBO.setReply(rs.getString(4));	     
						trendReplyBO.setAudit_date_time(rs.getString(5));
						
						list.add(trendReplyBO);	
					}
					
					
					return list;
					}
				}

			


}
