package com.nivesh.restfullServices.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;

import com.nivesh.bo.UserMstrBO;
import com.nivesh.bo.UserSessionBO;
import com.nivesh.command.login.LoginCommand;
import com.nivesh.command.signup.SignupCommand;
import com.nivesh.command.userprofile.UserProfileCommand;
import com.nivesh.exception.UserProfileException;
import com.nivesh.service.dashboard.IDashboardServices;
import com.nivesh.service.login.ILoginService;
import com.nivesh.service.signup.ISignupService;
import com.nivesh.service.userprofile.IUserProfileService;

@RestController
@RequestMapping(value="/rest")
public class LoginControlller {
	
	
	@Autowired
	ISignupService iSignupService;
	@Autowired
	ILoginService loginService;
	@Autowired
	IDashboardServices iDashboardServices;
	@Autowired
	IUserProfileService iUserProfileService;

	@RequestMapping(value = "/username/{uid}", method = RequestMethod.GET)
	public ResponseEntity <Boolean> SignupUserNameValidation(@PathVariable String uid)
			throws Exception {
		int loginProcess1 = iSignupService.checkUserName(uid);

		if (loginProcess1 == 1) {
		return new ResponseEntity<Boolean>(false, HttpStatus.OK);

		} else

			return new ResponseEntity<Boolean>(true,HttpStatus.OK);

	}
	
	@RequestMapping(value="/signup",method=RequestMethod.POST)
	public ResponseEntity<String> signup(@RequestBody SignupCommand signupCommand){
			String result=iSignupService.userRegistration(signupCommand);
			
			if (result.equals("unsuccess")) {
				return new ResponseEntity<String>("UNSUCESS", HttpStatus.INTERNAL_SERVER_ERROR);
			} else {
				return new ResponseEntity<String>("SUCCESS", HttpStatus.OK);
			}
			
			
	}
	@RequestMapping(value = "/login", method = RequestMethod.POST)
	public ResponseEntity<UserSessionBO> loginProcess(@RequestBody LoginCommand logincommand) throws Exception {
		
			String isLoginSuccess = null;
			isLoginSuccess = logincommand.getUserName();

			String loginProcess = loginService.checkUserName_pswd(logincommand);
			String loginProcessArray[] = loginProcess.split("##");
			String success = loginProcessArray[0]; // 0/1 Value
			String role = loginProcessArray[1];  // Role of Particuler User
			String duration = loginProcessArray[2]; // duration Remain of subscription
			String first_Login = loginProcessArray[3]; //First time login or not
			UserSessionBO userSessionBO = new UserSessionBO();
			if (!success.equals("0")) {
				//loginService.insertLoginHistoiry(isLoginSuccess,,listofInfo.get(1));
				
				userSessionBO.setUserName(isLoginSuccess);
				userSessionBO.setRole(role);
				userSessionBO.setUserRemainingDays(role +": "+duration+" days Left..");
				String subscriptionFlag = loginProcessArray[4]; // Getting Subscription Period is Over or Not
				if (subscriptionFlag.equals("0")) {
					return new ResponseEntity<UserSessionBO>(userSessionBO, HttpStatus.PAYMENT_REQUIRED);
				}
				if (first_Login.equalsIgnoreCase("N")) {
					return new ResponseEntity<UserSessionBO>(userSessionBO, HttpStatus.OK);

				} else if(first_Login.equalsIgnoreCase("Y")){
					return new ResponseEntity<UserSessionBO>(userSessionBO, HttpStatus.FOUND);
				}
			else
			{
				return new ResponseEntity<UserSessionBO>(userSessionBO, HttpStatus.INTERNAL_SERVER_ERROR);
			}
				
		}else{
			 return new ResponseEntity<UserSessionBO>(userSessionBO, HttpStatus.ACCEPTED);
		}
		
	}
	
	@RequestMapping(value = "/changePassword", method = RequestMethod.POST)
	public ResponseEntity<Integer> changePassword(@RequestBody ArrayList<String> list )
			throws Exception {
		
		int i = iDashboardServices.changePassword(list.get(0),list.get(1),list.get(2));
		System.out.println("========="+i);
		
		
		return new ResponseEntity<Integer>(HttpStatus.OK);
	}
	@RequestMapping(value = "/forgotPassword", method = RequestMethod.POST)
	public ResponseEntity<Integer> forgotPassword(@RequestBody ArrayList<String> list )
			throws Exception {
		
		int i = iDashboardServices.forgotPassword(list.get(0),list.get(1));
		System.out.println("========="+i);
		
		
		return new ResponseEntity<Integer>(HttpStatus.OK);
	}
	
	@RequestMapping(value = "/profile/{userName}", method = RequestMethod.GET)
	public ResponseEntity<UserProfileCommand> userProfile(@PathVariable String userName){
		System.out.println("========spring   "+userName);
		List<UserMstrBO> list = iUserProfileService.listof_UserSpecific_Info(userName);
		System.out.println("======   "+list);
		UserProfileCommand userProfileCommand = new UserProfileCommand();
		userProfileCommand.setUserName(list.get(0).getUname());
		userProfileCommand.setFirstName(list.get(0).getFirstname());
		userProfileCommand.setLastName(list.get(0).getLastname()+"");
		userProfileCommand.setCode(list.get(0).getLastname()+"");
		userProfileCommand.setMobile(""+list.get(0).getPh_no());
		userProfileCommand.setEmail(list.get(0).getEmail_id());
		//For Binding the Compbobox...
		String defalt = "Selecte------";
		if (list.get(0).getOccupation()==null) {
			list.get(0).setOccupation(defalt);
		}

		userProfileCommand.setAddressLine(list.get(0).getAddressLine());
		userProfileCommand.setOccupation(list.get(0).getOccupation());
		userProfileCommand.setState(list.get(0).getState());
		userProfileCommand.setCountry(list.get(0).getCountry());

		System.out.println("Profile : "+userProfileCommand);
		return new ResponseEntity<UserProfileCommand>(userProfileCommand, HttpStatus.OK);
	}

	@RequestMapping(value = "/profileUpdate", method = RequestMethod.POST)
	public ResponseEntity<Integer> userProfileUpdate(@RequestBody UserProfileCommand userProfileCommand)
			throws UserProfileException, IOException {
				System.out.println("update pro=======  "+userProfileCommand);
				userProfileCommand.setLastName(userProfileCommand.getCode());
				userProfileCommand.setCode(null);
			int i= iUserProfileService.insert_UserSpecificInfo(userProfileCommand);
				System.out.println("update pro=======  "+i);
			if(i==1){
				return new ResponseEntity<Integer>(1,HttpStatus.OK);
			}
			return new ResponseEntity<Integer>(0,HttpStatus.OK);
}
}