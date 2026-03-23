package com.nivesh.restfullServices.controller;

import java.text.ParseException;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;

import com.nivesh.bo.ActiveCompanyListBO;
import com.nivesh.bo.CompanyStockDetailsBO;
import com.nivesh.restfullServices.command.GraphCommand;
import com.nivesh.service.company.ICompanyService;
import com.nivesh.service.dashboard.IDashboardServices;

@RestController
@RequestMapping("/rest")
public class TrendController {

	@Autowired
	IDashboardServices iDashboardServices;

	@Autowired
	ICompanyService icompanyServices;

	@RequestMapping(value="/companydetailsQuotes", method=RequestMethod.POST)
	public ResponseEntity<List<Object>> getCompanyStockPriceQuotes(@RequestBody GraphCommand graphCommand) throws ParseException{
		System.out.println("Controller : ----  "+graphCommand);

		List<String> compnyList = graphCommand.getCompanyList();
		String year = graphCommand.getYear();
		int[] average = graphCommand.getMopvingAvarage();

		List<List<CompanyStockDetailsBO>> companyMovingAverageList=null;
		CompanyStockDetailsBO companyStockDetailsBO =null;
		List<Object> companyDetailsQuotesList=null;

		ActiveCompanyListBO activeCompanyListBO = icompanyServices.getsc_codeBaseCompanyName(compnyList.get(0));

		System.out.println(activeCompanyListBO);

		compnyList.add(activeCompanyListBO.getCompanyCode()+"");

		companyMovingAverageList=icompanyServices.getCompanyMovingAverage(compnyList, year, average);
		System.out.println("1 : "+companyMovingAverageList.size());
		companyStockDetailsBO=icompanyServices.getlivedataFeeds(compnyList.get(0));
		System.out.println("2 : "+companyStockDetailsBO);
		companyDetailsQuotesList= icompanyServices.getCompanyQuotesCalculation(companyMovingAverageList,companyStockDetailsBO);
		System.out.println("3 : "+companyDetailsQuotesList.size());

		return new ResponseEntity<List<Object>>(companyDetailsQuotesList, HttpStatus.OK);


	}

	@RequestMapping(value="/suggestion", method=RequestMethod.POST)
	public ResponseEntity<Map<String, Object>> getCompanySuggestion(@RequestBody List<String> companyName) throws ParseException{

		System.out.println(companyName.get(0));
		Map<String, Object> suggestion=null;

		suggestion=icompanyServices.getCompanySuggestion(companyName.get(0));
		System.out.println(suggestion);

		if(suggestion!=null){
			return new ResponseEntity<Map<String,Object>>(suggestion,HttpStatus.OK);
		}else{
			return new ResponseEntity<Map<String,Object>>(suggestion,HttpStatus.INTERNAL_SERVER_ERROR);
		}

	}



	@RequestMapping(value="/companyGraphDetails", method=RequestMethod.POST)
	public @ResponseBody ResponseEntity<List<List<CompanyStockDetailsBO>>> getCompanyStockPrice(@RequestBody GraphCommand graphCommand) throws ParseException{

		List<String> compnyList = graphCommand.getCompanyList();
		String year = graphCommand.getYear();
		int[] average = graphCommand.getMopvingAvarage();


		System.out.println("Getting Graph Data For "+graphCommand+"........................");

		ActiveCompanyListBO activeCompanyListBO = icompanyServices.getsc_codeBaseCompanyName(compnyList.get(0));
		System.out.println(activeCompanyListBO);
		compnyList.add(activeCompanyListBO.getCompanyCode()+"");

		List<List<CompanyStockDetailsBO>> companyMovingAverageList=null;
		companyMovingAverageList=icompanyServices.getCompanyMovingAverage(compnyList, year, average);

		System.out.println(companyMovingAverageList);

		return new ResponseEntity<List<List<CompanyStockDetailsBO>>>(companyMovingAverageList, HttpStatus.OK);
	}

}