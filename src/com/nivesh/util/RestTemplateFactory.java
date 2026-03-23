package com.nivesh.util;

import org.springframework.web.client.RestTemplate;

import com.nivesh.service.payment.InstamojoPaymentServiceImpl;

public class RestTemplateFactory implements IRestTemplateFactory, Cloneable {

    private RestTemplate restTemplate;
    private static volatile RestTemplateFactory restTemplateFactory;

    // Private constructor to enforce Singleton
    private RestTemplateFactory(RestTemplate restTemplate) {
        this.restTemplate = restTemplate;
    }

    @Override
    public IRest getRestObject(String str) {
        IRest iRest = null;
        switch (str) {
            case "PAYMENT":
                iRest = new InstamojoPaymentServiceImpl(restTemplate);
                break;
            // You can add more cases for other services if needed
        }
        return iRest;
    }

    public static RestTemplateFactory getInstance(RestTemplate restTemplate) {
        if (restTemplateFactory == null) {
            synchronized (RestTemplateFactory.class) {
                if (restTemplateFactory == null) {
                    restTemplateFactory = new RestTemplateFactory(restTemplate); // 👈 FIXED: Removed anonymous class
                }
            }
        }
        return restTemplateFactory;
    }

    // For deserialization or serialization safety
    public Object readResolve() {
        return restTemplateFactory;
    }

    // Prevent cloning
    @Override
    public Object clone() throws CloneNotSupportedException {
        return restTemplateFactory;
    }
}















//package com.nivesh.util;
//
//import org.springframework.web.client.RestTemplate;
//
//import com.nivesh.service.payment.InstamojoPaymentServiceImpl;
//
//public class RestTemplateFactory implements IRestTemplateFactory,Cloneable {
//
//	private RestTemplate restTemplate;
//	private static volatile RestTemplateFactory restTemplateFactory;
//	
//	private RestTemplateFactory(RestTemplate restTemplate) {
//		this.restTemplate = restTemplate;
//		
//	}
//	
//	
//	
//	@Override
//	public IRest getRestObject(String str) {
//		IRest iRest=null;
//		switch(str)
//		{
//		case "PAYMENT":iRest=new InstamojoPaymentServiceImpl(restTemplate);break;
//		
//		}
//		
//		return iRest;
//		
//	}
//	
//	public static RestTemplateFactory getInstance(RestTemplate restTemplate){
//		if(restTemplateFactory==null){
//			synchronized (RestTemplateFactory.class) {
//				if(restTemplateFactory==null)
//					restTemplateFactory=new RestTemplateFactory(restTemplate){
//					
//				};
//			}
//		}	
//		
//		return restTemplateFactory;
//	}
//	
//	public Object readresolve(){
//		return restTemplateFactory;
//	}
//	
//	@Override
//	public Object clone() throws CloneNotSupportedException {
//		// TODO Auto-generated method stub
//		return restTemplateFactory;
//	}
//	
//	
//	
//
//}
