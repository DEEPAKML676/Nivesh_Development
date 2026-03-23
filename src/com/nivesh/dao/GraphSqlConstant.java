package com.nivesh.dao;

public interface GraphSqlConstant {

	public static final String SQL_GETLIVE_DATAFEEDS="SELECT OPEN_PRICE,HIGH_PRICE,LOW_PRICE,CLOSE_PRICE,PREV_CLOSE_PRICE,VOLUME,VALUE,AUDIT_DATE_TIME  FROM niv_livedatafeeds WHERE COMPANYNAME=?;";
	

	public static final String SQL_GET_PRICEDATA="SELECT `LOW_PRICE`,`HIGH_PRICE`,`OPEN_PRICE`,`CLOSE_PRICE` FROM niv_companystockdetails WHERE `sc_code`=? AND `Date`='2018-01-31'";
			
	
	public static final String SQL_GETCOMPANYFOR_TICKER="SELECT COMPANYNAME FROM niv_daily_pattern_report WHERE FORMING_DATE = (SELECT MAX(FORMING_DATE) FROM niv_daily_pattern_report WHERE PATTERN_NAME!='UNAVAILABLE') AND (SUGGESTION='STRONG BUY' OR SUGGESTION='BUY') LIMIT 10";

	public static final String INSERT_INTO_niv_comment = "INSERT INTO niv_comment(sc_code,login_id,comment,status,audit_action,audit_date_time) VALUES(?,?,?,?,?,?)";
	
	public static final String SQL_GET_COMMENT="SELECT * FROM niv_comment WHERE sc_code=? order by comment_id desc";

	public static final String INSERT_INTO_niv_reply = "INSERT INTO niv_reply(comment_id,login_id,reply,audit_date_time) values(?,?,?,?)";

	public static final String SQL_GET_REPLY ="SELECT * FROM niv_reply WHERE comment_id=? order by reply_id asc";
;
}
	
