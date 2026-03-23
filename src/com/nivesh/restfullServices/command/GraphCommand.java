package com.nivesh.restfullServices.command;

import java.util.List;

public class GraphCommand {

	private List<String> companyList;
	private String year;
	private int[] mopvingAvarage;
	
	
	public List<String> getCompanyList() {
		return companyList;
	}
	public void setCompanyList(List<String> companyList) {
		this.companyList = companyList;
	}
	public String getYear() {
		return year;
	}
	public void setYear(String year) {
		this.year = year;
	}
	public int[] getMopvingAvarage() {
		return mopvingAvarage;
	}
	public void setMopvingAvarage(int[] mopvingAvarage) {
		this.mopvingAvarage = mopvingAvarage;
	}

	@Override
	public String toString() {
		return "GraphCommand [companyList=" + companyList + ", year=" + year
				+ ", mopvingAvarage=" + mopvingAvarage + "]";
	}
	
	
	
	
}
