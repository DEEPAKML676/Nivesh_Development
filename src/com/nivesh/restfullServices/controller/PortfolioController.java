package com.nivesh.restfullServices.controller;

import java.text.ParseException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;

import com.nivesh.bo.ActiveCompanyListBO;
import com.nivesh.bo.AfterSellBO;
import com.nivesh.bo.BuyStockBO;
import com.nivesh.bo.CapitalgainlossBO;
import com.nivesh.bo.LiveBSESensexBO;
import com.nivesh.command.portfolio.Portfolicommand;
import com.nivesh.command.portfolio.PortfolioHistorycommand;
import com.nivesh.service.company.ICompanyService;
import com.nivesh.service.portfolio.IPortfoliodataService;

@RestController
@RequestMapping("/rest")
public class PortfolioController {


	@Autowired
	private ICompanyService iCompanyService;

	@Autowired
	private IPortfoliodataService iPortfoliodataService;



	/**
	 * PREPARED BY :SANDEEP KUMAR
	 * NAME        :GET  DATA FOR SELL
	 * PURPOSE     :TO RETURN JSP PAGE WHICH DISPLAY ALL COMPANY RECORD  FOR SELL
	 * @throws ParseException 
	 * */
	@RequestMapping(value = "/portfoliohome", method = RequestMethod.POST)
	public  ResponseEntity<Map<String, Object>> getPortfolioStocksData(@RequestBody List<String> userNameList) throws ParseException {
		String userName;
		if (userNameList.size() == 0) {
			userName = "";
		} else {
			userName = userNameList.get(0);
		}

		System.out.println("Getting Portfolio Data......."+userName);

		List<BuyStockBO> portfoliobos;
		TreeMap<Float,String> topgain_loss=new TreeMap<>();
		float networth=0;
		Map<String,Object> map = new HashMap<String,Object>();
		portfoliobos=iPortfoliodataService.getSellDetails(userName);

		List<Float> totalinvestment = iPortfoliodataService.calculateTotalInvest(portfoliobos);
		//		List<LiveBSESensexBO> liveBSEList = iCompanyService.getTickerData();

		//		map.put("BSESensexValue" ,liveBSEList.get(liveBSEList.size()-1));
		map.put("Investment", totalinvestment.get(0));
		map.put("OverallGainLoss", totalinvestment.get(1));


		for(int i=0;i<portfoliobos.size();i++)
		{  
			topgain_loss.put(portfoliobos.get(i).getAppreciation(),portfoliobos.get(i).getSc_name());
			networth=networth+portfoliobos.get(i).getCurrent_value();
		}
		if (topgain_loss.isEmpty()) {
			map.put("top_gainer_company","No Gainers");
			map.put("top_losser_company","No Looser");
		} else {
			List<LiveBSESensexBO> livedataPortfolioComp=null;
			List<String> bseSensexBOs=new ArrayList<>();
			if (topgain_loss.lastKey() > 0) {
				map.put("top_gainer_company",topgain_loss.get(topgain_loss.lastKey()));


				bseSensexBOs.add(topgain_loss.get(topgain_loss.lastKey()));
				livedataPortfolioComp=iCompanyService.getDataForBanners(bseSensexBOs);
				map.put("top_gainer_company_value",livedataPortfolioComp.get(0).getCurrent_Value());
				map.put("top_gainer_company_variation",livedataPortfolioComp.get(0).getChang_points());
				map.put("top_gainer_company_per",livedataPortfolioComp.get(0).getChange_per());

			}else{
				map.put("top_gainer_company","No Gainer");
			}
			if (topgain_loss.firstKey() < 0) {
				List<LiveBSESensexBO> livedataPortfolioComp1=null;
				List<String> bseSensexBOs1=new ArrayList<>();
				map.put("top_losser_company",topgain_loss.get(topgain_loss.firstKey()));
				bseSensexBOs1.add(topgain_loss.get(topgain_loss.firstKey()));
				livedataPortfolioComp1=iCompanyService.getDataForBanners(bseSensexBOs1);
				map.put("top_losser_company_value",livedataPortfolioComp1.get(0).getCurrent_Value());
				map.put("top_losser_company_variation",livedataPortfolioComp1.get(0).getChang_points());
				map.put("top_losser_company_per",livedataPortfolioComp1.get(0).getChange_per());
			}else{
				map.put("top_losser_company","No Looser");
			}

			map.put("Networth",Math.round(networth*100.00)/100.00);
			map.put("overallGainLossPer", totalinvestment.get(3));
		}
		map.put("My_Stocks",portfoliobos);

		System.out.println("DATA : "+map);
		return new ResponseEntity<Map<String, Object>>(map,HttpStatus.OK);
	}


	@RequestMapping(value = "/getSaparateDataList", method = RequestMethod.POST)
	public  ResponseEntity<List<BuyStockBO>> geteditByNames(@RequestBody List<String> data) {
		System.out.println("GET SAPARTED DATA FOR DELET OR EDIT.....START..");
		System.out.println("Company Name : "+data.get(0)+", Username  : "+data.get(1));
		List<BuyStockBO> dataList=iPortfoliodataService.getSellList(data.get(0),data.get(1));
		System.out.println("GET SAPARTED DATA FOR DELET OR EDIT.....FINISH..."+dataList);
		if (dataList == null || dataList.size() == 0) {
			return new ResponseEntity<List<BuyStockBO>>(dataList,HttpStatus.INTERNAL_SERVER_ERROR);
		} else {
			return new ResponseEntity<List<BuyStockBO>>(dataList,HttpStatus.OK);
		}

	} 


	@RequestMapping(value = "/deleteStocks", method = RequestMethod.POST)
	public  ResponseEntity<Integer>  getDeleteByNames(@RequestBody List<Object> data) throws ParseException {
		System.out.println("DELETE STOCKS.....START");
		List<?> listofP_id = (List<?>) data.get(0);
		String userName = (String) data.get(1);
		int deleteList[]=iPortfoliodataService.getDeleteList(listofP_id,userName);
		System.out.println("DELETE STOCKS.....FINISH : --> "+deleteList);
		if(deleteList!=null){
			return new ResponseEntity<Integer>(1,HttpStatus.OK);
		}else{
			return new ResponseEntity<Integer>(0,HttpStatus.INTERNAL_SERVER_ERROR);
		}
	}   


	@RequestMapping(value = "/editStock/{username}", method = RequestMethod.POST)
	public  ResponseEntity<Integer> editStocks(@PathVariable String username,@RequestBody Portfolicommand portfolicommand) throws ParseException, java.text.ParseException {
		System.out.println("Data Going for Upadation.....Username :-> "+username+", Data : --> "+portfolicommand);
		int[] editList=iPortfoliodataService.getEditList(portfolicommand,username);
		System.out.println("Data Updation Finis : "+editList);
		if(editList!=null){
			return new ResponseEntity<Integer>(1,HttpStatus.OK);
		}else{
			return new ResponseEntity<Integer>(1,HttpStatus.INTERNAL_SERVER_ERROR);
		}
	}

	@RequestMapping(value = "/sellStock/{username}",method=RequestMethod.POST)
	public ResponseEntity<List<Object>> sellstock(@PathVariable String username,@RequestBody Portfolicommand portfolicommand) throws ParseException, java.text.ParseException {

		List<Object> dataList = new ArrayList<>();
		List<AfterSellBO> sellDataList = null;
		sellDataList = iPortfoliodataService.insertsell(portfolicommand,username);

		if(sellDataList.isEmpty())
		{     
			return new ResponseEntity<List<Object>>(dataList,HttpStatus.INTERNAL_SERVER_ERROR);
		}else{
			List<CapitalgainlossBO> capitalbolist=	iPortfoliodataService.getCapitalData(sellDataList);
			dataList.addAll(sellDataList);
			dataList.addAll(capitalbolist);
			return new ResponseEntity<List<Object>>(dataList,HttpStatus.OK);
		}
	}



	@Autowired
	ICompanyService icompanyServices;

	@RequestMapping(value = "/addStock/{username}", method = RequestMethod.POST)
	public  ResponseEntity<Integer> addStocks(@PathVariable String username,@RequestBody Portfolicommand portfolicommand) throws ParseException {

		String companyName = portfolicommand.getCompany()[0];
		ActiveCompanyListBO activeCompanyListBO = icompanyServices.getsc_codeBaseCompanyName(companyName);
		String[] sc_code = new String[1];
		sc_code[0] = activeCompanyListBO.getCompanyCode()+"";
		portfolicommand.setSc_code(sc_code);

		System.out.println("ADD STOCKS TO PORTRFOLIO ..... Username : "+username+", Command : "+portfolicommand);

		List<BuyStockBO> portfoliobos = iPortfoliodataService.insert(portfolicommand,username);

		System.out.println("SUCCESSFULLY STOCK ADDED....>>> "+portfoliobos);
		if (portfoliobos != null) {
			return new ResponseEntity<Integer>(1,HttpStatus.OK);
		}else{
			return new ResponseEntity<Integer>(0,HttpStatus.INTERNAL_SERVER_ERROR);
		}
	}


	@RequestMapping(value = "/getHistoryData/{userName}", method = RequestMethod.POST)
	public  ResponseEntity<List> getPortfolioHistoryData(@RequestBody PortfolioHistorycommand portfolioHistoryCommand,@PathVariable String userName) throws ParseException {
		System.out.println("portfolio history is calling");

		List<AfterSellBO> portfoliobost=iPortfoliodataService.getHistoryData(portfolioHistoryCommand,userName);
		List<CapitalgainlossBO> capitalbolist=	iPortfoliodataService.getCapitalData(portfoliobost);
		ArrayList<Object> list= new ArrayList<Object>();
		list.add(portfoliobost);
		list.add(capitalbolist);
		System.out.println("=====port history======="+portfoliobost);
		
	if (portfoliobost != null) {
		if (portfoliobost.size() != 0) {
			return new ResponseEntity<List>(list,HttpStatus.OK);
		}else{
			return new ResponseEntity<List>(list,HttpStatus.NO_CONTENT);			
		}
	}else{
		return new ResponseEntity<List>(list,HttpStatus.INTERNAL_SERVER_ERROR);
	}	
		  
	
	
	}

	
}   

