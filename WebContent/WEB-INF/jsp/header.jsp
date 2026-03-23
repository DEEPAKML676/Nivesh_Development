<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@taglib uri="http://www.springframework.org/tags" prefix="spring"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>


<script type="text/javascript">
	$(document).ready(function() {
		$(".trigger").click(function() {
			$(".panel1").toggle("fast");
			$(this).toggleClass("active");
			return false;
		});
	});
	function blinker() {
		$('.blinking').fadeOut(500);
		$('.blinking').fadeIn(500);
	}
	setInterval(blinker, 1000);
</script>

<style type="text/css">
#main-menu ul {
	margin: -8px auto;
	padding: 0px;
	position: relative;
}
.form-container {
	width: 360px;
	min-height: 40px;
	margin: 6px 0 10px 0;
	overflow: hidden;
	text-align: left;
	border: 1px solid #ccc;
	-moz-border-radius: 8px;
	-webkit-border-radius: 8px;
	border-radius: 8px;
	background-image: -webkit-gradient(linear, left top, left bottom, from(#f8f8f8),
		to(#eeeeee));
	background-image: -webkit-linear-gradient(top, #f8f8f8, #eeeeee);
	background-image: -moz-linear-gradient(top, #f8f8f8, #eeeeee);
	background-image: -ms-linear-gradient(top, #f8f8f8, #eeeeee);
	background-image: -o-linear-gradient(top, #f8f8f8, #eeeeee);
	background-image: linear-gradient(top, #f8f8f8, #eeeeee);
	-moz-box-shadow: 0 4px 0 #ddd, 0 6px 8px rgba(0, 0, 0, .5);
	-webkit-box-shadow: 0 4px 0 #ddd, 0 6px 8px rgba(0, 0, 0, .5);
	box-shadow: 0 4px 0 #ddd, 0 6px 8px rgba(0, 0, 0, .5);
}

.search-field {
	float: left;
	width: 300px;
	height: 30px;
	margin: 6px 0 0 6px;
	padding: 0 6px;
	font-family: 'Open Sans', Arial, sans-serif;
	font-size: 14px;
	color: #888;
	font-style: italic;
	font-weight: 200;
	background: #fff;
	border: 1px solid #ccc;
	-moz-border-radius: 8px;
	-webkit-border-radius: 8px;
	border-radius: 8px;
	background-image: -webkit-gradient(linear, left top, left bottom, from(#f5f5f5),
		to(#ffffff));
	background-image: -webkit-linear-gradient(top, #f5f5f5, #ffffff);
	background-image: -moz-linear-gradient(top, #f5f5f5, #ffffff);
	background-image: -ms-linear-gradient(top, #f5f5f5, #ffffff);
	background-image: -o-linear-gradient(top, #f5f5f5, #ffffff);
	background-image: linear-gradient(top, #f5f5f5, #ffffff);
	-moz-box-shadow: 0 1px 1px #e2e2e2 inset, 0 1px 0 #fff;
	-webkit-box-shadow: 0 1px 1px #e2e2e2 inset, 0 1px 0 #fff;
	box-shadow: 0 1px 1px #e2e2e2 inset, 0 1px 0 #fff;
}
}
</style>

<link href="<c:url value="/resources/dist/autocomplete/jquery-ui.css"/>"
	rel="stylesheet">
<script
	src="<c:url value="/resources/dist/autocomplete/jquery-ui.js" />"></script>

<script type="text/javascript"
	src="<c:url value="/resources/angular/controller/module_controller.js"/>"></script>
<script type="text/javascript"
	src="<c:url value="/resources/angular/service/module_service.js"/>"></script>
<script type="text/javascript"
	src="<c:url value="/resources/angular/controller/loginController.js"/>"></script>
<script type="text/javascript"
	src="<c:url value="/resources/angular/service/loginService.js"/>"></script>

<script type="text/javascript"
	src="<c:url value="/resources/angular/controller/autoCompleteController.js"/>"></script>
<script type="text/javascript"
	src="<c:url value="/resources/angular/service/autoCompleteService.js"/>"></script>


<!-- For Datepicker -->
<link href="<c:url value="/resources/css/datepicker.css"/>"
	rel="stylesheet" type="text/css" />	
<script src="<c:url value="/resources/js/datepicker.js"/>"></script>
<script src="<c:url value="/resources/js/init.js"/>"></script>


</head>
<body>
<noscript>
			<meta HTTP-EQUIV="REFRESH"
				content="3; url=<c:url value="/javascriptdisabled" />">
		</noscript>
	<div class="row" style="z-index: 1">
		<div class="col-sm-12 col-md-12">
			<div class="col-sm-12 col-md-4">
				<a href="#">
				<!--<c:url value="/login_home"/>"--> <img
					src="<c:url value="/resources/header/images/logo.png"/>"
					class="img-responsive" />
				</a>
			</div>

			<div class="col-sm-6 col-md-4" ng-controller="AutoCompleteController"
				style="margin-left: 0px;">
				<form class="form-container"
					action="${pageContext.request.contextPath}/graphpattern/graph/details"
					method="post" novalidate name="form">
					<input type="hidden" name="companyName1"
						ng-model="CommancompanyName" required> <input type="text"
						id="automplete-2" name="companyName" placeholder="Search company"
						class="search-field" ng-model="CommancompanyName"
						ng-change="search()"> &nbsp;
					<button style="margin-top: 7px;" ng-disabled="form.$invalid"
						type="submit" class="btn btn-primary">
						<i class="fa fa-search"></i>
					</button>
				</form>
			</div>

			<div class="col-sm-6 col-md-4" style="margin-top: 12px; ">

				<div class="col-sm-8 col-md-8" align="right">
					<div class="nav navbar-right top-nav">
						<button type="submit"
							class="dropdown-toggle btn btn-success btn-md"
							data-toggle="dropdown">
							<i class="fa fa-user"></i> ${sessionScope.sessionBO.userName} <i
								class="fa fa-chevron-down"></i>
						</button>
						<ul class="dropdown-menu">
							<li><a href="${pageContext.request.contextPath}/profile"><i
									class="fa fa-fw fa-pencil"></i>Profile</a></li>
							<li><a href="${pageContext.request.contextPath}/settings"><i
									class="fa fa-fw fa-gear"></i>Change Password</a></li>
							<%-- <li class="divider"></li>
								<li><a href="${pageContext.request.contextPath}/logout/"><i
									class="fa fa-fw fa-power-off"></i> Log Out</a></li> --%>
						</ul>
					</div>
				</div>

				<div class="col-sm-4 col-md-4" align="left">
					<form action="${pageContext.request.contextPath}/logout/"
						method="get">
						
						<button type="submit" class="btn btn-danger btn-md">
							<i class="fa fa-sign-out"></i> Logout
						</button>
					</form>
				</div>

			</div>
		</div>
	</div>


	<div class="row" style="background-color: #7c7c7f;z-index: 99999">
		<div id="menu-container" class="col-sm-11 col-md-11"
			ng-controller="ModuleController"
			data-ng-init="getModules('${sessionScope.sessionBO.role }')">
			<nav id="main-menu" >
				<ul class="menu" >

				<li class="menu-item-simple-parent"><a
					href="<c:url value="/dashboard/home/home"/>">Home</a></li>

				<li class="menu-item-simple-parent"
					ng-repeat="allmodules in listmodules"><a
					ng-repeat-start="(menu, value) in allmodules" href="#">{{menu}}</a>
					<ul class="sub-menu" style="z-index: 9999999">
						<li ng-repeat="(key1, value1) in value"><a
							href="${pageContext.request.contextPath}{{key1}}">
								<div ng-repeat="(submenu, value2) in value1">{{submenu}}</div>
						</a></li>
					</ul>
					<p ng-repeat-end></p></li>
					
					<li class="menu-item-simple-parent"><a
					href="<c:url value="/graphpattern/latestpattern"/>">Latest Suggestions<span class="blinking" 
					style="font-size:12px;color:rgb(255,255, 255);">
					<sup style="width=10px;height:6px;background:red;border:1px;border-radius:4px">&nbsp New &nbsp</sup></span></a>
                                                                </li>
					

				<li class="menu-item-simple-parent"><a
					href="<c:url value="/dashboard/aboutus/home"/>">About Us</a></li>


				<li class="menu-item-simple-parent"><a
					href="<c:url value="/dashboard/contactus/home"/>">Contact Us</a></li>

			<!-- 	<li class="menu-item-simple-parent"><a
					href="<c:url value="/dashboard/subscribe/home"/>">Customer Area<span class="blinking" 
					style="font-size:12px;color:rgb(255,255, 255);">
					<sup style="width=10px;height:6px;background:red;border:1px;border-radius:4px">&nbsp New &nbsp</sup></span></a>
                                                                </li>
																-->
				<li class="menu-item-simple-parent"><a
					href="<c:url value="/graphpattern/quotation"/>"> Quotation<span class="blinking"
						style="font-size: 16px; color: rgb(255, 255, 255);"><sup
							style="height: 10px; background: red; border: 1px; border-radius: 4px">&nbsp
								31-01-2018 &nbsp</sup></span></a></li>
					
					
					  <li class="menu-item-simple-parent">
                 <a href="#">Algorithmic Efficacy<span class="blinking" style="font-size:16px;color:rgb(255,255, 255);"><sup style="width=16px;height:10px;background:red;border:1px;border-radius:4px">&nbsp 01-01-2019 &nbsp</sup></span></a>
                   <ul class="sub-menu" style="z-index:999"> 
                      <li><a href="#">THREE MONTHS</a>
                           <ul class="sub-menu" style="left:180px;top:27px;">
						    <li><a href="#myModal7" data-toggle="modal">15-12-2018 To 31-12-2018</a></li>
						   <li><a href="#myModal5" data-toggle="modal">1-12-2018 To 15-12-2018</a></li>
						   <li><a href="#myModal3" data-toggle="modal">15-11-2018 To 30-11-2018</a></li>
						   
						    
						    
						   
						  
						  
						      
						   
						    
						
						    
						    
						   
						    
					

                      
                           </ul>
                      </li> 
                      <li><a href="#"> SIX MONTHS</a>
                      <ul class="sub-menu" style="left:180px;top:27px;">
					  <li><a href="#myModal6" data-toggle="modal">15-12-2018 To 31-12-2018</a></li>
					   <li><a href="#myModal4" data-toggle="modal">1-12-2018 To 15-12-2018</a></li>
					   <li><a href="#myModal2" data-toggle="modal">15-11-2018 To 30-11-2018</a></li>
					    
					  
					  

                      
                           </ul>
                      </li>
                     </ul>
                  </li>    
                      
                      

			</ul>
			</nav>
		</div>

		<div class="col-sm-1 col-md-1" style="z-index: 1">
			<a class="trigger" href="#" style="color: white">Feedback</a>
		</div>
		<div class="panel1" ng-controller="LoginController" style="z-index: 999999">
			<form method="post" name="form1" novalidate>
				<div>
				<div id="{{hideMe}}">	<h4>{{results}}</h4></div>
				
					<p ng-show="feedbacks" style="color: green; font-size: medium;">
						Please wait.. <img
							src="<c:url value="/resources/images/load.gif"/>" height="50px"
							width="50px">
					</p>
					<div
						ng-class="{ 'has-error' : form1.names.$invalid && (form1.names.$dirty || submitted)}">
						<p style="color: red; margin-top: -10px"
							ng-show="form1.names.$error.required && (form1.names.$dirty || submitted)"
							class="help-block">FirstName required...</p>
						<span style="color: red; margin-top: -10px"
							ng-show="form1.name.$invalid && form1.name.$error.pattern && (form1.name.$dirty || submitted)"
							class="help-block">Only Alphabetics is allow... </span> <span
							style="color: red; margin-top: -10px"
							ng-show="form1.names.$error.maxlength " class="help-block">Name
							Length less than 20</span>
					</div>
					<div
						ng-class="{ 'has-error' : form1.Email.$invalid && (form1.Email.$dirty || submitted)}">
						<p style="color: red; margin-top: -10px"
							ng-show="form1.Email.$error.required && (form1.Email.$dirty || submitted)"
							class="help-block">Email Id required...</p>
						<span style="color: red; margin-top: -10px"
							ng-show="form1.Email.$invalid && form1.Email.$error.pattern && (form1.Email.$dirty || submitted)"
							class="help-block">Email pattern
							like:_ab1bc2._asc@gmail.(com/in) </span> <span
							style="color: red; margin-top: -10px"
							ng-show="form1.Email.$error.maxlength " class="help-block">Email
							Length less than 40</span>
					</div>
					<div
						ng-class="{ 'has-error' : form1.messages.$invalid && (form1.messages.$dirty || submitted)}">
					</div>

				</div>
				<div>
					<div class="form-group">
						<input id="name" name="names" ng-model="names" type="text"
							placeholder="Name(*)" ng-maxlength="20" class="form-control"
							ng-pattern="/^[a-zA-Z ]*$/" ng-init="names='${sessionScope.sessionBO.userName  }'" required>
					</div>
					
<%-- 					ng-init="{{names='${sessionScope.sessionBO.userName  }'}}" --%>
					<div class="form-group">
						<input id="email" name="Email" type="text" ng-model="Email"
							placeholder="Email Address(*)" ng-maxlength="40"
							class="form-control"
							ng-pattern="/^[_a-z0-9]+(\.[_a-z0-9]+)*@[a-z0-9-]+(\[a-z0-9-]+)*(\.[com|in]{2,3})$/"
							required>
					</div>
					<div class='form-group'>
						<select class="form-control" ng-model="category"
							ng-options="category.value as category.name for category in categoryList"></select>
					</div>
					<div class="form-group">
						<textarea class="form-control" id="messages" name="messages"
							ng-model="messages" ng-maxlength="500"
							placeholder="Enter your message for us here. We will get back to you as soon as possible.."
							rows="5" required></textarea>
							<p style="color: red; margin-top: 0px"
							ng-show="form1.messages.$error.required && (form1.messages.$dirty || submitted)"
							class="help-block">Message is required...</p>
						<span style="color: red; margin-top: 0px"
							ng-show="form1.messages.$error.maxlength " class="help-block">Message
							Length less than 500</span>
					</div>
					<div class="form-group">
						<button type="submit" ng-disabled="form1.$invalid"
							class="btn btn-primary btn-md pull-left" ng-click="feedback()">Submit</button>
					</div>
				</div>

			</form>
		</div>
	</div>
 <div class="modal fade" id="myModal2" role="dialog">
		<div class="modal-dialog modal-lg">

			<div class="modal-content">
				<div class="modal-header" style="text-align: center">

					<button type="button" class="close" data-dismiss="modal">&times;</button>
					<h2 class="modal-title" style="color: green">
						<center>
							Success Rate of Suggestions <span style="color: red"><b>80-100
									%</b></span>
						</center>
					</h2>
					<br>
					<h4 class="modal-title">
						<center>6 Month's Algorithmic Efficacy For  20-11-2018 To 30-11-2018    </center>
					</h4>
				</div>

				<div class="modal-body">

					<div class="table-responsive">
						<table class="table table-bordered table-hover table-condensed"
							style="border: 1px solid rgb(204, 204, 204); box-shadow: rgba(0, 0, 0, 0.298039) 0px 0px 10px; z-index: 2">


							<tr>
								<th rowspan="2"
									style="color: blue; text-align: center; vertical-align: middle; font-size: 18px">BSE
									SENSEX</th>

								<th>Price on  30-05-2018</th>
								<th>Current Price</th>
								<th>%Change</th>
							</tr>



							<tr>

								<td><b>34906.11</b></td>
								<td><b>36194.3</b></td>
								<td style="color: green"><b>+ 3.69</b></td>
							</tr>

						</table>
					</div>

					<div class="table-responsive">
						<table class="table table-bordered table-hover table-condensed">
							<caption style="text-align: center">
								<h4>Top 10 Companies List Displayed On Dec 3, 2018 </h4>
							</caption>
							<thead>
								<tr>
									<th>Company Name</th>
									<th>Pattern Name</th>
									<th>Suggestion</th>
									<th>Detected Date</th>
									<th>Detected Price</th>
									<th>Current Price</th>
									<th>%Change</th>
								</tr>
							</thead>
							 <tbody>
	 
	
	 <tr>
	  
	   <td>CG-VAK SOFTWARE  EXPORTS LTD.</td>
	   <td>30DMA CROSSES 100DMA UPWARD</td>
	   <td>STRONG BUY</td>
	   <td>24-05-2018</td>
	    <td>29.9</td>
	     <td>58.1</td>
	   <td style="color:rgb(0,179,0)"><b>+  94.31</b></td>
	</tr>
	
	 <tr>
	   
	   <td>IOL CHEMICALS  PHARMACEUTICALS LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>21-05-2018</td>
	    <td>97.5</td>
	     <td>169.2</td>
	   <td style="color:rgb(0,179,0)"><b>+  73.54</b></td>
	</tr>
	
	 <tr>
	  
	   <td>PUNJAB CHEMICALS AND CROP PROTECTION LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>22-05-2018</td>
	    <td>473.0</td>
	     <td>640.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  35.31</b></td>
	</tr>
	
	 <tr>
	
	   <td>DANLAW TECHNOLOGIES INDIA LTD.</td>
	   <td>UPTREND</td>
	   <td>STRONG BUY</td>
	   <td>29-05-2018</td>
	    <td>82.8</td>
	     <td>108.5</td>
	   <td style="color:rgb(0,179,0)"><b>+  31.04</b></td>
	</tr>
	
	 <tr>
	 
	   <td>DIVIS LABORATORIES LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>21-05-2018</td>
	    <td>1092.45</td>
	     <td>1427.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  30.62</b></td>
	</tr>
	
	 <tr>
	 
	   <td>Shree Ajit Pulp And Paper Ltd</td>
	   <td>30DMA CROSSES 100DMA UPWARD</td>
	   <td>STRONG BUY</td>
	   <td>29-05-2018</td>
	    <td>214.0</td>
	     <td>270.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  26.17</b></td>
	</tr>
	
	 <tr>
	  
	   <td>SESHASAYEE PAPER  BOARDS LTD.</td>
	   <td>UPTREND</td>
	   <td>STRONG BUY</td>
	   <td>28-05-2018</td>
	    <td>930.0</td>
	     <td>1149.8</td>
	   <td style="color:rgb(0,179,0)"><b>+  23.63</b></td>
	</tr>
	
	 <tr>
	  
	   <td>WEST COAST PAPER MILLS LTD.</td>
	   <td>UPTREND</td>
	   <td>STRONG BUY</td>
	   <td>22-05-2018</td>
	    <td>281.4</td>
	     <td>344.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  22.25</b></td>
	</tr>
	
	 <tr>
	   
	   <td>LUMAX AUTO TECHNOLOGIES LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>29-05-2018</td>
	    <td>169.6</td>
	     <td>200.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  17.92</b></td>
	</tr>
	
	 <tr>
	  
	   <td>GLOBUS SPIRITS LTD.</td>
	   <td>UPTREND</td>
	   <td>STRONG BUY</td>
	   <td>21-05-2018</td>
	    <td>130.0</td>
	     <td>153.3</td>
	   <td style="color:rgb(0,179,0)"><b>+  17.92</b></td>
	</tr>
	
	
	</tbody>	
	</table>
	</div>
	</div>
	
	<div class="modal-footer">
	<button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
	</div>
	
	</div>
	</div>
	</div>
	
	
	<div class="modal fade" id="myModal3" role="dialog">
		<div class="modal-dialog modal-lg">

			<div class="modal-content">
				<div class="modal-header" style="text-align: center">

					<button type="button" class="close" data-dismiss="modal">&times;</button>
					<h2 class="modal-title" style="color: green">
						<center>
							Success Rate of Suggestions <span style="color: red"><b>80-100
									%</b></span>
						</center>
					</h2>
					<br>
					<h4 class="modal-title">3 Month's Algorithmic Efficacy For
						20-11-2018 To 30-11-2018  </h4>
				</div>

				<div class="modal-body">

					<div class="table-responsive">
						<table class="table table-bordered table-hover table-condensed"
							style="border: 1px solid rgb(204, 204, 204); box-shadow: rgba(0, 0, 0, 0.298039) 0px 0px 10px; z-index: 2">


							<tr>
								<th rowspan="2"
									style="color: blue; text-align: center; vertical-align: middle; font-size: 18px">BSE
									SENSEX</th>

								<th>Price on 30-08-2018</th>
								<th>Current Price</th>
								<th>%Change</th>
							</tr>



							<tr>

								<td><b>38690.1</b></td>
								<td><b>36194.3</b></td>
								<td style="color: red"><b>-6.45</b></td>
							</tr>

						</table>
					</div>

					<div class="table-responsive">
						<table class="table table-bordered table-hover table-condensed">
							<caption style="text-align: center">
								<h4>Top 10 Companies List Displayed On Dec 3, 2018  </h4>
							</caption>
							<thead>
								<tr>
									<th>Company Name</th>
									<th>Pattern Name</th>
									<th>Suggestion</th>
									<th>Detected Date</th>
									<th>Detected Price</th>
									<th>Current price</th>
									<th>%Change</th>
								</tr>
							</thead>
						<tbody>
	 
	
	 <tr>
	  
	   <td>Oyeeee Media Ltd</td>
	   <td>30DMA CROSSES 100DMA UPWARD</td>
	   <td>STRONG BUY</td>
	   <td>24-08-2018</td>
	    <td>2.95</td>
	     <td>6.59</td>
	   <td style="color:rgb(0,179,0)"><b>+  123.39</b></td>
	</tr>
	
	 <tr>
	  
	   <td>RAMA PAPER MILLS LTD.</td>
	   <td>30DMA CROSSES 100DMA UPWARD</td>
	   <td>STRONG BUY</td>
	   <td>21-08-2018</td>
	    <td>16.94</td>
	     <td>29.3</td>
	   <td style="color:rgb(0,179,0)"><b>+  72.96</b></td>
	</tr>
	
	 <tr>

	   <td>BAJAJ STEEL INDUSTRIES LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>29-08-2018</td>
	    <td>231.0</td>
	     <td>342.9</td>
	   <td style="color:rgb(0,179,0)"><b>+  48.44</b></td>
	</tr>
	
	 <tr>
	 
	   <td>HINDUSTAN FLUOROCARBONS LTD.</td>
	   <td>30DMA CROSSES 100DMA UPWARD</td>
	   <td>STRONG BUY</td>
	   <td>27-08-2018</td>
	    <td>14.39</td>
	     <td>18.2</td>
	   <td style="color:rgb(0,179,0)"><b>+  26.48</b></td>
	</tr>
	
	 <tr>
	  
	   <td>SCANPOINT GEOMATICS LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>28-08-2018</td>
	    <td>28.45</td>
	     <td>35.6</td>
	   <td style="color:rgb(0,179,0)"><b>+  25.13</b></td>
	</tr>
	
	 <tr>
	
	   <td>COCHIN MINERALS  RUTILE LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>20-08-2018</td>
	    <td>164.7</td>
	     <td>190.95</td>
	   <td style="color:rgb(0,179,0)"><b>+  15.94</b></td>
	</tr>
	
	 <tr>
	   
	   <td>HONEYWELL AUTOMATION INDIA LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>28-08-2018</td>
	    <td>21300.0</td>
	     <td>22142.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  3.95</b></td>
	</tr>
	
	 <tr>
	   
	   <td>M.M.FORGINGS LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>20-08-2018</td>
	    <td>602.45</td>
	     <td>611.1</td>
	   <td style="color:rgb(0,179,0)"><b>+  1.44</b></td>
	</tr>
	
	 <tr>
	  
	   <td>Infinite Computer Solutions (India) Ltd</td>
	   <td>UPTREND</td>
	   <td>STRONG BUY</td>
	   <td>21-08-2018</td>
	    <td>455.4</td>
	     <td>460.7</td>
	   <td style="color:rgb(0,179,0)"><b>+  1.16</b></td>
	</tr>
	
	 <tr>
	 
	   <td>Arnold Holdings Ltd</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>30-08-2018</td>
	    <td>10.35</td>
	     <td>10.35</td>
	   <td style="color:rgb(0,179,0)"><b>+  0.00</b></td>
	</tr>
	
	
	</tbody>
	
	</table>
	</div>
	</div>
	
	<div class="modal-footer">
	<button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
	</div>
	
	</div>
	</div>
	</div>
	
	
	<div class="modal fade" id="myModal5" role="dialog">
		<div class="modal-dialog modal-lg">

			<div class="modal-content">
				<div class="modal-header">

					<button type="button" class="close" data-dismiss="modal">&times;</button>
					<h2 class="modal-title" style="color: green">
						<center>
							Success Rate of Suggestions <span style="color: red"><b>80-100
									%</b></span>
						</center>
					</h2>
					<br>
					<h4 class="modal-title">
						<center>Three Month's Algorithmic Efficacy For 04-12-2018 To 14-12-2018   </center>
					</h4>
				</div>

				<div class="modal-body">


					<div class="table-responsive">
						<table class="table table-bordered table-hover table-condensed"
							style="border: 1px solid rgb(204, 204, 204); box-shadow: rgba(0, 0, 0, 0.298039) 0px 0px 10px; z-index: 2">


							<tr>
								<th rowspan="2"
									style="color: blue; text-align: center; vertical-align: middle; font-size: 18px">BSE
									SENSEX</th>

								 <th>Price on 14-09-2018 </th>
								<th>Current Price</th>
								<th>%Change</th>
							</tr>



							<tr>

								<td><b>38090.64</b></td>
	<td><b>35962.93</b></td>
								<td style="color: red"><b>-5.59</b></td>
							</tr>

						</table>
					</div>



					<div class="table-responsive">
						<table class="table table-bordered table-hover table-condensed">
							<caption style="text-align: center">
								<h4>Top 10 Companies List Displayed On Dec 17, 2018 </h4>
							</caption>
							<thead>
								<tr>
									<th>Company Name</th>
									<th>Pattern Name</th>
									<th>Suggestion</th>
									<th>Detected Date</th>
									<th>Detected Price</th>
									<th>Current price</th>
									<th>%Change</th>
								</tr>
							</thead>
							<tbody>
	 
<tr>
	   <td>COCHIN MINERALS  RUTILE LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>05-09-2018</td>
	    <td>160.0</td>
	     <td>215.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  34.38</b></td>
	</tr>
	
	
	  <tr>
	   <td>FILATEX INDIA LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>06-09-2018</td>
	    <td>52.0</td>
	     <td>61.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  17.31</b></td>
	</tr>
	
	 <tr>
	  
	   <td>HINDUSTAN UNILEVER LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>04-09-2018</td>
	    <td>1589.0</td>
	     <td>1856.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  16.80</b></td>
	</tr>
	
	 <tr>
	   <td>N.K.INDUSTRIES LTD.</td>
	   <td>30DMA CROSSES 100DMA UPWARD</td>
	   <td>STRONG BUY</td>
	   <td>07-09-2018</td>
	    <td>43.5</td>
	     <td>49.8</td>
	   <td style="color:rgb(0,179,0)"><b>+  14.48</b></td>
	</tr>
	
	 <tr>
	   <td>HAVELLS INDIA LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>10-09-2018</td>
	    <td>637.0</td>
	     <td>710.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  11.46</b></td>
	</tr>
	
	 <tr>
	  
	   <td>MARICO LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>05-09-2018</td>
	    <td>337.55</td>
	     <td>373.75</td>
	   <td style="color:rgb(0,179,0)"><b>+  10.72</b></td>
	</tr>
	
	 <tr>
	   <td>AARTI INDUSTRIES LTD.</td>
	   <td>UPTREND</td>
	   <td>STRONG BUY</td>
	   <td>11-09-2018</td>
	    <td>1328.7</td>
	     <td>1436.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  8.08</b></td>
	</tr>
	
	 <tr>
	   <td>GLAXOSMITHKLINE CONSUMER HEALTHCARE LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>07-09-2018</td>
	    <td>7197.0</td>
	     <td>7761.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  7.84</b></td>
	</tr>
	
	 <tr>
	   <td>MAHARASHTRA SCOOTERS LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>04-09-2018</td>
	    <td>2913.0</td>
	     <td>3077.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  5.63</b></td>
	</tr>
	
	 <tr>
	   <td>PUNJAB CHEMICALS AND CROP PROTECTION LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>11-09-2018</td>
	    <td>660.0</td>
	     <td>684.4</td>
	   <td style="color:rgb(0,179,0)"><b>+  3.70</b></td>
	</tr>
	
	</tbody>
	
	</table>
	</div>
	</div>
	
	<div class="modal-footer">
	<button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
	</div>
	
	</div>
	</div>
	</div>
	
<div class="modal fade" id="myModal4" role="dialog">
		<div class="modal-dialog modal-lg">

			<div class="modal-content">
				<div class="modal-header" style="text-align: center">

					<button type="button" class="close" data-dismiss="modal">&times;</button>
					<h2 class="modal-title" style="color: green">
						<center>
							Success Rate of Suggestions <span style="color: red"><b>80-100
									%</b></span>
						</center>
					</h2>
					<br>
					<h4 class="modal-title">6 Month's Algorithmic Efficacy For
						 04-12-2018 To 14-12-2018 </h4>
				</div>

				<div class="modal-body">


					<div class="table-responsive">
						<table class="table table-bordered table-hover table-condensed"
							style="border: 1px solid rgb(204, 204, 204); box-shadow: rgba(0, 0, 0, 0.298039) 0px 0px 10px; z-index: 2">


							<tr>
								<th rowspan="2"
									style="color: blue; text-align: center; vertical-align: middle; font-size: 18px">BSE
									SENSEX</th>

								<th>Price on 14-06-2018 </th>
								<th>Current Price</th>
								<th>%Change</th>
							</tr>



							<tr>

								<td><b>35599.82</b></td>
	<td><b>35962.93</b></td>
								<td style="color: green"><b>+ 1.02</b></td>
							</tr>

						</table>
					</div>

					<div class="table-responsive">
						<table class="table table-bordered table-hover table-condensed">
							<caption style="text-align: center">
								<h4>Top 10 Companies List Displayed On  Dec 17, 2018</h4>
							</caption>
							<thead>
								<tr>
									<th>Company Name</th>
									<th>Pattern Name</th>
									<th>Suggestion</th>
									<th>Detected Date</th>
									<th>Detected Price</th>
									<th>Current Price</th>
									<th>%Change</th>
								</tr>
							</thead>
							<tbody>
	 
	 <tr>
	   <td>SAKUMA EXPORTS LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>04-06-2018</td>
	    <td>19.8</td>
	     <td>32.2</td>
	   <td style="color:rgb(0,179,0)"><b>+  62.63</b></td>
	</tr>
	
	 <tr>
	   <td>PAUSHAK LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>05-06-2018</td>
	    <td>1518.9</td>
	     <td>2280.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  50.11</b></td>
	</tr>
	
	 <tr>
	   <td>GMM PFAUDLER LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>04-06-2018</td>
	    <td>851.5</td>
	     <td>1222.55</td>
	   <td style="color:rgb(0,179,0)"><b>+  43.58</b></td>
	</tr>
	
	 <tr>
	   <td>SAFARI INDUSTRIES (INDIA) LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>07-06-2018</td>
	    <td>590.1</td>
	     <td>772.5</td>
	   <td style="color:rgb(0,179,0)"><b>+  30.91</b></td>
	</tr>
	
	 <tr>
	  
	   <td>PUNJAB CHEMICALS AND CROP PROTECTION LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>04-06-2018</td>
	    <td>542.4</td>
	     <td>684.4</td>
	   <td style="color:rgb(0,179,0)"><b>+  26.18</b></td>
	</tr>
	
	 <tr>
	  
	   <td>3M INDIA LTD.</td>
	   <td>UPTREND</td>
	   <td>STRONG BUY</td>
	   <td>08-06-2018</td>
	    <td>18365.05</td>
	     <td>23000.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  25.24</b></td>
	</tr>
	
	 <tr>
	   <td>TASTY BITE EATABLES LTD.</td>
	   <td>UPTREND</td>
	   <td>STRONG BUY</td>
	   <td>07-06-2018</td>
	    <td>7769.9</td>
	     <td>9150.1</td>
	   <td style="color:rgb(0,179,0)"><b>+  17.76</b></td>
	</tr>
	
	 <tr>
	  
	   <td>Kama Holdings Limited.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>06-06-2018</td>
	    <td>4481.0</td>
	     <td>5251.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  17.18</b></td>
	</tr>
	
	 <tr>
	   <td>TECHNOCRAFT INDUSTRIES (INDIA) LTD.</td>
	   <td>UPTREND</td>
	   <td>STRONG BUY</td>
	   <td>14-06-2018</td>
	    <td>494.15</td>
	     <td>566.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  14.54</b></td>
	</tr>
	
	 <tr>
	   <td>HINDUSTAN UNILEVER LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>13-06-2018</td>
	    <td>1621.5</td>
	     <td>1856.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  14.46</b></td>
	</tr>	
	</tbody>
	
	</table>
	</div>
	</div>
	
	<div class="modal-footer">
	<button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
	</div>
	
	</div>
	</div>
	</div>
	
	
	<div class="modal fade" id="myModal6" role="dialog">
		<div class="modal-dialog modal-lg">

			<div class="modal-content">
				<div class="modal-header" style="text-align: center">

					<button type="button" class="close" data-dismiss="modal">&times;</button>
					<h2 class="modal-title" style="color: green">
						<center>
							Success Rate of Suggestions <span style="color: red"><b>80-100
									%</b></span>
						</center>
					</h2>
					<br>
					<h4 class="modal-title">6 Month's Algorithmic Efficacy For  21-12-2018 To 31-12-2018  </h4>
				</div>

				<div class="modal-body">


					<div class="table-responsive">
						<table class="table table-bordered table-hover table-condensed"
							style="border: 1px solid rgb(204, 204, 204); box-shadow: rgba(0, 0, 0, 0.298039) 0px 0px 10px; z-index: 2">


							<tr>
								<th rowspan="2"
									style="color: blue; text-align: center; vertical-align: middle; font-size: 18px">BSE
									SENSEX</th>

								<th>Price on 30-06-2018   </th>
								<th>Current Price</th>
								<th>%Change</th>
							</tr>



							<tr>

									<td><b>35037.64</b></td>
									<td><b>36068.33</b></td>
								<td style="color: green"><b>+2.94 </b></td>
							</tr>

						</table>
					</div>

					<div class="table-responsive">
						<table class="table table-bordered table-hover table-condensed">
							<caption style="text-align: center">
								<h4>Top 10 Companies List Displayed On Jan 1, 2019 </h4>
							</caption>
							<thead>
								<tr>
									<th>SI.No.</th>
									<th>Company Name</th>
									<th>Pattern Name</th>
									<th>Suggestion</th>
									<th>Detected Date</th>
									<th>Detected Price</th>
									<th>Current Price</th>
									<th>%Change</th>
								</tr>
							</thead>
							<tbody>
								  <tr>
	 <tr>
	   <td align="center">1</td>
	   <td>BIRLA ERICSSON OPTICAL LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>28-06-2018</td>
	    <td>79.3</td>
	     <td>196.05</td>
	   <td style="color:rgb(0,179,0)"><b>+  147.23</b></td>
	</tr>
	
	 <tr>
	   <td align="center">2</td>
	   <td>PAUSHAK LTD.</td>
	   <td>UPTREND</td>
	   <td>STRONG BUY</td>
	   <td>28-06-2018</td>
	    <td>1431.0</td>
	     <td>2370.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  65.62</b></td>
	</tr>
	
	 <tr>
	   <td align="center">3</td>
	   <td>NATIONAL PEROXIDE LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>27-06-2018</td>
	    <td>2945.75</td>
	     <td>4334.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  47.13</b></td>
	</tr>
	
	 <tr>
	   <td align="center">4</td>
	   <td>GMM PFAUDLER LTD.</td>
	   <td>UPTREND</td>
	   <td>STRONG BUY</td>
	   <td>25-06-2018</td>
	    <td>809.0</td>
	     <td>1181.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  45.98</b></td>
	</tr>
	
	 <tr>
	   <td align="center">5</td>
	   <td>VIMTA LABS LTD.</td>
	   <td>UPTREND</td>
	   <td>STRONG BUY</td>
	   <td>26-06-2018</td>
	    <td>215.75</td>
	     <td>314.75</td>
	   <td style="color:rgb(0,179,0)"><b>+  45.89</b></td>
	</tr>
	
	 <tr>
	   <td align="center">6</td>
	   <td>SURAJ PRODUCTS LTD.</td>
	   <td>30DMA CROSSES 100DMA UPWARD</td>
	   <td>STRONG BUY</td>
	   <td>22-06-2018</td>
	    <td>20.0</td>
	     <td>28.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  40.00</b></td>
	</tr>
	
	 <tr>
	   <td align="center">7</td>
	   <td>VIPUL DYE CHEM LTD.</td>
	   <td>UPTREND</td>
	   <td>STRONG BUY</td>
	   <td>25-06-2018</td>
	    <td>167.8</td>
	     <td>200.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  19.19</b></td>
	</tr>
	
	 <tr>
	   <td align="center">8</td>
	   <td>UNITED BREWERIES LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>27-06-2018</td>
	    <td>1155.9</td>
	     <td>1374.95</td>
	   <td style="color:rgb(0,179,0)"><b>+  18.95</b></td>
	</tr>
	
	 <tr>
	   <td align="center">9</td>
	   <td>EXCEL CROP CARE LTD.</td>
	   <td>UPTREND</td>
	   <td>STRONG BUY</td>
	   <td>26-06-2018</td>
	    <td>3100.0</td>
	     <td>3661.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  18.10</b></td>
	</tr>
	
	 <tr>
	   <td align="center">10</td>
	   <td>COLGATE-PALMOLIVE (INDIA) LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>27-06-2018</td>
	    <td>1180.05</td>
	     <td>1349.5</td>
	   <td style="color:rgb(0,179,0)"><b>+  14.36</b></td>
	</tr>
	
	
	
	</tbody>
	
	</table>
	</div>
	</div>
	
	<div class="modal-footer">
	<button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
	</div>
	
	</div>
	</div>
	</div>
	
	
<div class="modal fade" id="myModal7" role="dialog">
		<div class="modal-dialog modal-lg">

			<div class="modal-content">
				<div class="modal-header" style="text-align: center">

					<button type="button" class="close" data-dismiss="modal">&times;</button>
					<h2 class="modal-title" style="color: green">
						<center>
							Success Rate of Suggestions <span style="color: red"><b>80-100
									%</b></span>
						</center>
					</h2>
					<br>
					<h4 class="modal-title">3 Month's Algorithmic Efficacy For  21-12-2018 To 31-12-2018    </h4>
				</div>

				<div class="modal-body">


					<div class="table-responsive">
						<table class="table table-bordered table-hover table-condensed"
							style="border: 1px solid rgb(204, 204, 204); box-shadow: rgba(0, 0, 0, 0.298039) 0px 0px 10px; z-index: 2">


							<tr>
								<th rowspan="2"
									style="color: blue; text-align: center; vertical-align: middle; font-size: 18px">BSE
									SENSEX</th>

								<th>Price on 30-09-2018</th>
								<th>Current Price</th>
								<th>%Change</th>
							</tr>



							<tr>

								<td><b>36227.14</b></td>
								<td><b>36068.33</b></td>
								<td style="color: red"><b>-0.43</b></td>
							</tr>

						</table>
					</div>

					<div class="table-responsive">
						<table class="table table-bordered table-hover table-condensed">
							<caption style="text-align: center">
								<h4>Top 10 Companies List Displayed On Jan 1, 2019 </h4>
							</caption>
							<thead>
								<tr>
									<th>Sl.No.</th>
									<th>Company Name</th>
									<th>Pattern Name</th>
									<th>Suggestion</th>
									<th>Detected Date</th>
									<th>Detected Price</th>
									<th>Current Price</th>
									<th>%Change</th>
								</tr>
							</thead>
							<tbody>
								 <tr>
	  
	 <tr>
	   <td align="center">1</td>
	   <td>IOL CHEMICALS  PHARMACEUTICALS LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>28-09-2018</td>
	    <td>120.4</td>
	     <td>167.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  38.70</b></td>
	</tr>
	
	 <tr>
	   <td align="center">2</td>
	   <td>VINATI ORGANICS LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>27-09-2018</td>
	    <td>1279.9</td>
	     <td>1646.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  28.60</b></td>
	</tr>
	
	 <tr>
	   <td align="center">3</td>
	   <td>GMM PFAUDLER LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>21-09-2018</td>
	    <td>950.0</td>
	     <td>1181.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  24.32</b></td>
	</tr>
	
	 <tr>
	   <td align="center">4</td>
	   <td>KENNAMETAL INDIA LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>28-09-2018</td>
	    <td>877.0</td>
	     <td>1078.9</td>
	   <td style="color:rgb(0,179,0)"><b>+  23.02</b></td>
	</tr>
	
	 <tr>
	   <td align="center">5</td>
	   <td>Bajaj Finance Limited</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>26-09-2018</td>
	    <td>2174.65</td>
	     <td>2637.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  21.26</b></td>
	</tr>
	
	 <tr>
	   <td align="center">6</td>
	   <td>VIMTA LABS LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>28-09-2018</td>
	    <td>262.0</td>
	     <td>314.75</td>
	   <td style="color:rgb(0,179,0)"><b>+  20.13</b></td>
	</tr>
	
	 <tr>
	   <td align="center">7</td>
	   <td>CENLUB INDUSTRIES LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>24-09-2018</td>
	    <td>66.95</td>
	     <td>80.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  19.49</b></td>
	</tr>
	
	 <tr>
	   <td align="center">8</td>
	   <td>USHA MARTIN LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>21-09-2018</td>
	    <td>30.4</td>
	     <td>36.1</td>
	   <td style="color:rgb(0,179,0)"><b>+  18.75</b></td>
	</tr>
	
	 <tr>
	   <td align="center">9</td>
	   <td>IPCA LABORATORIES LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>21-09-2018</td>
	    <td>687.9</td>
	     <td>805.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  17.02</b></td>
	</tr>
	
	 <tr>
	   <td align="center">10</td>
	   <td>GOLDSTONE INFRATECH LTD.</td>
	   <td>UPTREND</td>
	   <td>BUY</td>
	   <td>24-09-2018</td>
	    <td>201.35</td>
	     <td>233.0</td>
	   <td style="color:rgb(0,179,0)"><b>+  15.72</b></td>
	</tr>
	
	
	
	</tbody>
	
	</table>
	</div>
	</div>
	
	<div class="modal-footer">
	<button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
	</div>
	
	</div>
	</div>
	</div>
	
	
	
</body>
</html>