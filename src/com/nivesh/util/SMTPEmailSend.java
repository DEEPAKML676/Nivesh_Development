package com.nivesh.util;

//import com.amazonaws.services.simpleemail.model.SendCustomVerificationEmailRequest;
//import com.amazonaws.services.simpleemail.model.SendCustomVerificationEmailResult;
//import com.amazonaws.services.simpleemail.AbstractAmazonSimpleEmailService;
//import com.amazonaws.services.simpleemail.AmazonSimpleEmailServiceClient;
//import com.amazonaws.services.simpleemail.AmazonSimpleEmailServiceAsyncClient;


import java.io.UnsupportedEncodingException;
import java.util.Properties;

import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

import org.springframework.stereotype.Component;

import com.nivesh.bo.EmailBO;

@Component
public class SMTPEmailSend implements IEmailMessageSend {

	/*@Test
	//@DisplayName("send custom verification email")
	void sendCustomVerificationEmail() {
	    SendCustomVerificationEmailRequest sendCustomVerificationEmailRequest = new SendCustomVerificationEmailRequest();
	    sendCustomVerificationEmailRequest.setEmailAddress("contact@company.com");
	    sendCustomVerificationEmailRequest.setTemplateName("MyMailTemplate");
	    SendCustomVerificationEmailResult sendCustomVerificationEmailResult = amazonSimpleEmailService.sendCustomVerificationEmail(sendCustomVerificationEmailRequest);
	    System.out.println(sendCustomVerificationEmailResult.getMessageId());

	}*/
	
	@Override
	public void sendMail(final EmailBO emailBO) {

				/*1st step) Get the session object*/
				
				String SMTP_USERNAME = "AKIARAY7U62A6FTPFYEB";
				String SMTP_PASSWORD = "BJoQDbeZ3qBwRa3YIFoitNrLHPXNnq4x19opZetmyn30";
				int PORT = 587;
				//String HOST = "equityjudge.com";
				String HOST = "email-smtp.ap-south-1.amazonaws.com";
				String CONFIGSET = "ConfigSet";
				
				// Create a Properties object to contain connection configuration information.
		    	Properties props = System.getProperties();
		    	props.put("mail.transport.protocol", "smtp");
		    	props.put("mail.smtp.port", PORT); 
		    	props.put("mail.smtp.starttls.enable", "true");
		    	props.put("mail.smtp.auth", "true");

				
		    	Session session = Session.getDefaultInstance(props);
				//2nd step)compose message
				
				try {
					System.out.println("TO: "+emailBO.getReciverEmailId()+" FROM: "+emailBO.getSenderEmailId());
			        MimeMessage msg = new MimeMessage(session);
			        msg.setFrom(new InternetAddress(emailBO.getSenderEmailId(),"Equityjudge Support Team"));
			        msg.setRecipient(Message.RecipientType.TO, new InternetAddress(emailBO.getReciverEmailId()));
			        msg.setSubject(emailBO.getSubject());
			        msg.setContent(emailBO.getMessage(),"text/html");
			        
			        // Add a configuration set header. Comment or delete the 
			        // next line if you are not using a configuration set
			        //msg.setHeader("X-SES-CONFIGURATION-SET", CONFIGSET);
			        
			        // Create a transport.
			        Transport transport = session.getTransport();
			        
			        System.out.println("Sending..."+emailBO.getReciverEmailId());
		            
			        //SendCustomVerificationEmailRequest sendCustomVerificationEmailRequest = new SendCustomVerificationEmailRequest();
			        //AmazonSimpleEmailServiceAsyncClient amazonSimpleEmailService = new AmazonSimpleEmailServiceAsyncClient();
			        //sendCustomVerificationEmailRequest.setEmailAddress(emailBO.getReciverEmailId());
				    //sendCustomVerificationEmailRequest.setTemplateName("equityjudge");
				    //SendCustomVerificationEmailResult sendCustomVerificationEmailResult = amazonSimpleEmailService.sendCustomVerificationEmail(sendCustomVerificationEmailRequest);
				    //System.out.println(sendCustomVerificationEmailResult.getMessageId());

			        
			        // Connect to Amazon SES using the SMTP username and password you specified above.
		            transport.connect(HOST, SMTP_USERNAME, SMTP_PASSWORD);
		        	
		            // Send the email.
		            transport.sendMessage(msg, msg.getAllRecipients());
		            System.out.println("Email sent!");

				} catch (MessagingException e) {
					throw new RuntimeException(e);
				} catch (UnsupportedEncodingException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				} catch (Exception e) {
					System.out.println(e);
				}
		    
		    }

}
