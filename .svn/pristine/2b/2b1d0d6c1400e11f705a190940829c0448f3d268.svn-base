package com.nivesh.restfullServices.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;

import com.nivesh.command.dashboard.ContactUsCommand;
import com.nivesh.service.dashboard.IDashboardServices;

@RestController
@RequestMapping("/rest")
public class ContactUsController {
	
	@Autowired
	IDashboardServices iDashboardServices;
	
	
	/*PURPOSE:FOR CONTACT US PAGE SENDING MAIL(AFTER LOIN PAGE)
	 *CREATED BY: SUNIL GAUSWAMI 
	 *PARAMETER: LIST OF VALUES 
	 *OUTPUT: RETURN MESSAGE */
	@RequestMapping(value = "/contactus", method = RequestMethod.POST)
	public ResponseEntity<String> submitContactUsData(@RequestBody ContactUsCommand contactUsCommand) 
	{
	    System.out.println(contactUsCommand);
	    int i = iDashboardServices.contactUs(contactUsCommand);
	
	    if (i!=0) {
	    	   return new ResponseEntity(HttpStatus.OK);
		} else {
			   return new ResponseEntity(HttpStatus.INTERNAL_SERVER_ERROR);
		}
	 
	
	}
}