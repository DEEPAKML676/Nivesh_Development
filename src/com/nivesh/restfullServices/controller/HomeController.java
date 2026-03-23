package com.nivesh.restfullServices.controller;

import java.text.ParseException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;

import com.nivesh.bo.ActiveCompanyListBO;
import com.nivesh.bo.DailyPatternReportBO;
import com.nivesh.bo.LiveBSESensexBO;
import com.nivesh.controller.login.LoginController;
import com.nivesh.service.company.ICompanyService;

@RestController
@RequestMapping(value="/rest")
public class HomeController {

	@Autowired
	ICompanyService icompanyServices;
	
//	@RequestMapping(value="/getTodaysHighlight",method=RequestMethod.GET, consumes = "application/json", produces = "application/json")
	@RequestMapping(value="/getTodaysHighlight",method=RequestMethod.GET)
	public ResponseEntity<List<DailyPatternReportBO>> home(){
		System.out.println("Daily Pattern Report Method Calling....");
		List<DailyPatternReportBO> dailyPatternReportBOs = icompanyServices.getHilightesCompanyData(LoginController.NUMBEROF_COMPNY_FOR_HIGHLIGHT);
		return new ResponseEntity<List<DailyPatternReportBO>>(dailyPatternReportBOs,HttpStatus.OK);
	}
	
	
	
	@RequestMapping(value = "/getCompanyListByName/{companyName}", method = RequestMethod.GET)
	public  ResponseEntity<List<ActiveCompanyListBO>> getCompanyName(@PathVariable String companyName) {
	
		System.out.println("GET COMPANY ANME LIST BY NAME Calling....."+companyName);
		List<ActiveCompanyListBO> companyNameList = null;
		companyNameList = icompanyServices.getCompanyList(companyName);
		System.out.println(companyNameList.size());
		return new ResponseEntity<List<ActiveCompanyListBO>>(companyNameList,HttpStatus.OK);
	}
	
	@RequestMapping(value = "/getTickerData", method = RequestMethod.GET)
	public  ResponseEntity<List<LiveBSESensexBO>> getTickerData() throws ParseException {
	
		System.out.println("GET TICKER DATA is Calling.....");
		
		List<LiveBSESensexBO> liveBSEList = icompanyServices.getTickerData();

		return new ResponseEntity<List<LiveBSESensexBO>>(liveBSEList,HttpStatus.OK);
	}
}
