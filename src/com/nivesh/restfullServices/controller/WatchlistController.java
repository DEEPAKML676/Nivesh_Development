package com.nivesh.restfullServices.controller;

import java.text.ParseException;
import java.util.ArrayList;
import java.util.List;

import javax.inject.Inject;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;

import com.nivesh.bo.ActiveCompanyListBO;
import com.nivesh.bo.AfterSellBO;
import com.nivesh.bo.CapitalgainlossBO;
import com.nivesh.bo.LiveBSESensexBO;
import com.nivesh.bo.UserSessionBO;
import com.nivesh.bo.WatchListBO;
import com.nivesh.command.portfolio.PortfolioHistorycommand;
import com.nivesh.service.company.ICompanyService;
import com.nivesh.service.portfolio.IPortfoliodataService;
import com.nivesh.service.watchlist.IWatchListService;

@RestController
@RequestMapping(value="/rest")
public class WatchlistController {
	@Autowired
	IWatchListService iWatchListService;
	@Autowired
	ICompanyService icompanyServices;
	@Inject
	IPortfoliodataService iPortfoliodataService;

	public void setiPortfoliodataService(IPortfoliodataService iPortfoliodataService) {
		this.iPortfoliodataService = iPortfoliodataService;
	}
	@RequestMapping(value="/addwatchlist" , method=RequestMethod.POST)
	public ResponseEntity<Integer> addToWatchlist(@RequestBody ArrayList<String> list )
			throws Exception {
		
		 ActiveCompanyListBO activeCompanyListBO = icompanyServices.getsc_codeBaseCompanyName(list.get(0));
		String companyCode= activeCompanyListBO.getCompanyCode()+"";
		WatchListBO watchListBO=null;
		watchListBO = new WatchListBO();
		watchListBO.setCompany_code(Integer.parseInt(companyCode));
		watchListBO.setCompany_name(list.get(0));
		String userID=list.get(1);
		int i=iWatchListService.addToWatchList(watchListBO,userID);
		System.out.println("----------"+i);
		return new ResponseEntity<Integer>(i,HttpStatus.OK);
		
	}
	
	@RequestMapping(value="/watchlisthome/{userName}", method=RequestMethod.GET)
	public ResponseEntity<List<WatchListBO>> WatchListHome(@PathVariable String userName){
		List<WatchListBO> watchList = null;
		watchList=iWatchListService.getWatchList(userName);
		System.out.println("spring watchlist controller-------"+watchList);
		return new ResponseEntity<List<WatchListBO>>(watchList,HttpStatus.OK);
	}

	@RequestMapping(value="/delete", method=RequestMethod.POST)
	public ResponseEntity<Integer> deleteWatchlist(@RequestBody ArrayList<String> list )
			throws Exception {
		ActiveCompanyListBO activeCompanyListBO = icompanyServices.getsc_codeBaseCompanyName(list.get(0));
		String companyCode= activeCompanyListBO.getCompanyCode()+"";
		int deleteStatus=iWatchListService.deleteWatchList(Integer.parseInt(companyCode),list.get(1));
		//watchListAftrDelt=iWatchListService.getWatchList(userId);
		System.out.println("spring cont==="+deleteStatus);
		return new ResponseEntity<Integer>(1,HttpStatus.OK);
		
	}
	
}
