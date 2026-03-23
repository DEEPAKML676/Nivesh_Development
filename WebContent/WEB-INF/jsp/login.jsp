<%@page import="com.nivesh.command.signup.SignupCommand"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@taglib uri="http://www.springframework.org/tags" prefix="spring"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>


<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">

<script type="text/javascript"
	src="<c:url value="/resources/angular/controller/graphController.js"/>"></script>
<script type="text/javascript"
	src="<c:url value="/resources/angular/service/graphService.js"/>"></script>
<script type="text/javascript"
	src="<c:url value="/resources/angular/service/watchlist_Service.js"/>"></script>

<link href="<c:url value="/resources/css/graph.css"/>" rel="stylesheet">
<script src="<c:url value="/resources/js/graph.js" />"></script>

<script type="text/javascript"
	src="<c:url value="/resources/angular/controller/autoCompleteController.js"/>"></script>
<script type="text/javascript"
	src="<c:url value="/resources/angular/service/autoCompleteService.js"/>"></script>


<link href="<c:url value="/resources/dist/autocomplete/jquery-ui.css"/>"
	rel="stylesheet">
<script
	src="<c:url value="/resources/dist/autocomplete/jquery-ui.js" />"></script>
<script type="text/javascript">
	function blinker() {
		$('.blinking').fadeOut(500);
		$('.blinking').fadeIn(500);
	}
	setInterval(blinker, 1000);
</script>


<style type="text/css">
.panel.with-nav-tabs .nav-tabs {
	border-bottom: none;
}

.nv-legend {
	transform: translate(-80px);
}
</style>

</head>
<body ng-app="myApp" ng-controller="GraphController"
	data-ng-init="passCompanyNameMain('${FirstCompny.companyName }','${FirstCompny.companyCode }','${FirstCompny.companyId }')">

	<div class="row" style="background-color: #ECF0F1;"
		ng-controller="AutoCompleteController">
		<div class="col-sm-12 col-md-12"
			style="margin-top: 5px; margin-bottom: -10px; margin-left: -10px"
			align="left">
			<form
				action="${pageContext.request.contextPath}/graphpattern/graph/detailsList"
				method="post" novalidate name="form">
				<div class="form-group col-sm-5 col-md-3">
					<input type="hidden" name="companyName1"
						ng-model="CommancompanyName" required> <input type="text"
						id="automplete-2" name="companyName" placeholder="Search company"
						class="form-control input-sm" ng-model="CommancompanyName"
						ng-change="search2()">
				</div>
				<div class="col-sm-1 col-md-1">
					<button ng-disabled="form.$invalid" type="submit"
						class="btn btn-primary btn-sm">Search</button>
				</div>
			</form>
		</div>
	</div>

	<div class="row" style="margin-top: 0px; margin-bottom: 0px">
		<div class="col-sm-12 col-md-12">
			<marquee scrollamount="8"
				style="margin-top: 0px; font-size: medium;  color: black;">
					<span style="font-size: 16px; color:white; font-size: medium;" class="blinking">
				<sup style="height: 10px; background: green; border: 1px; border-radius: 3px">
						!! Happy New Year 2018 !!</sup></span>
						<span style="font-family: Dekko; font-size: 20px; color: #cc7000; font-weight: bold;">&nbsp;&nbsp;&nbsp; 
				Trust </span>
				<span style="Alegreya;font-size: 22px; color: #d62929;"><b>EQUITYJUDGE</b></span>. 
				<span style="font-family: Dekko; font-size: 20px; color: #cc7000; font-weight: bold;">Computers and algorithm do not</span> 
				<span style="Alegreya;font-size: 22px; color: #d62929; font-weight: bolder;">cheat</span> 
				<span style="font-family: Dekko; font-size: 20px; color: #cc7000; font-weight: bold;"> and do not</span>
				 <span style="Alegreya;font-size: 22px; color: #d62929; font-weight: bolder;">lies......</span>
				&nbsp;&nbsp;  
				${news}
				</marquee>

			<ul id="myCompany">
				<c:forEach items="${LiveBSE }" var="liveBSE">
					<li>&#10148; <font color="blue">${liveBSE.companyName }:</font>
						${liveBSE.current_Value } <small><c:if
								test="${liveBSE.chang_points <=0 }">
								<font color="red">[&#9660;${liveBSE.chang_points }(${liveBSE.change_per }%)]</font>
							</c:if> <c:if test="${liveBSE.chang_points >0 }">
								<font color="green">[&#9650;${liveBSE.chang_points }(${liveBSE.change_per }%)]</font>
							</c:if></small>
					</li>
				</c:forEach>
			</ul>
		</div>
	</div>

	<div class="wrapper">

		<div class="col-sm-12 col-md-12" align="center">
			<c:if test="${not empty msg}">
				<!-- <script type="text/javascript">
				alert('${msg }');
			</script> -->
				<p align="center" style="color: red; font-size: x-large;">${msg }</p>
				<p align="center" style="color: green; font-size: x-large;">
					For Subscribe click here... <a
						href="<c:url value="/subscription"/>"><u>Customer Area</u></a>
			</c:if>
			<c:if test="${not empty msgg}">
				<p align="center" style="color: green; font-size: large;">
					<b>${msgg }</b>
				</p>
			</c:if>
			<c:if test="${not empty userUNSuccessResult}">
				<p align="center" style="color: red; font-size: large;">
					<b>${userUNSuccessResult}</b>
				</p>
			</c:if>
		</div>


		<div class="container">
			<script async
				src="//pagead2.googlesyndication.com/pagead/js/adsbygoogle.js"></script>
			<!-- Below Header -->
			<ins class="adsbygoogle" style="display: block"
				data-ad-client="ca-pub-2771723368908519" data-ad-slot="6802850383"
				data-ad-format="auto"></ins>
			<script>
				(adsbygoogle = window.adsbygoogle || []).push({});
			</script>
			<div class="row">
				<h3
					style="color: brown; font-weight: bolder; font-family: sans-serif;">
					<i class="glyphicon glyphicon"></i> Welcome to Equityjudge
				</h3>
			</div>

			<div class="row col-sm-12 col-md-12">
				<p align="justify" style="color: gray; font-size: 15px">
					<i class="glyphicon glyphicon-hand-right"></i>
					&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Equityjudge is a product aimed
					at serving the general investing community who are not expert in
					taking decision with regard to equity investing.The Effort can be
					described as "EQUITY INVESTMENT MADE EASY" in nut shell .The
					investor can arrive at investment decision by using this platform
					which will be well informed , sound and even better than the expert
					advice. The suggestions made on the platform are devoid of
					emotions, sentiments and any element of vested interest.
				</p>
			</div>
			<br>
			<div class="row">
				<div class="col-sm-12 col-md-12">
					<div class="col-sm-6 col-md-8">
						<div class="box">
							<div id="myCarousel" class="carousel slide" data-ride="carousel">
								<ol class="carousel-indicators">
									<li data-target="#myCarousel" data-slide-to="0" class="active"></li>
									<li data-target="#myCarousel" data-slide-to="1"></li>
								</ol>
								<div class="carousel-inner">
									<div class="item active">
										<div class="box-header with-border" align="center">
											<h3 class="box-title">
												<a href="#" style="color: green;"><b>THREE MONTHS
														ALGORITHMIC EFFICACY</b> </a> <a class="left carousel-control"
													href="#myCarousel" data-slide="prev"> <span
													class="glyphicon glyphicon-chevron-left"></span> <span
													class="sr-only">Previous</span>
												</a> <a class="right carousel-control" href="#myCarousel"
													data-slide="next"> <span
													class="glyphicon glyphicon-chevron-right"></span> <span
													class="sr-only">Next</span>
												</a>
											</h3>
										</div>
										<div class="box-body">
											<div class="table-responsive">
												<table class="table no-margin">
													<thead>
														<tr>
															<th>Company Name</th>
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
	 <td>HINDUSTAN UNILEVER LTD.</td>
           <td>STRONG BUY</td>
           <td>10-01-2020</td>
            <td>1955.0</td>
             <td>2489.75</td>
           <td style="color:rgb(0,179,0)"><b>+  27.35</b></td>
        </tr>

         <tr>
           <td>NESTLE INDIA LTD.</td>
           <td>STRONG BUY</td>
           <td>06-01-2020</td>
            <td>14855.0</td>
             <td>17323.2</td>
           <td style="color:rgb(0,179,0)"><b>+  16.62</b></td>
        </tr>

         <tr>
           <td>Avenue Supermarts Ltd.</td>
           <td>STRONG BUY</td>
           <td>08-01-2020</td>
            <td>1871.2</td>
             <td>2181.9</td>
           <td style="color:rgb(0,179,0)"><b>+  16.60</b></td>
        </tr>

         <tr>
           <td>DEEPAK NITRITE LTD.</td>
           <td>BUY</td>
           <td>06-01-2020</td>
            <td>394.9</td>
             <td>447.7</td>
           <td style="color:rgb(0,179,0)"><b>+  13.37</b></td>
        </tr>

         <tr>
           <td>HAWKINS COOKERS LTD.</td>
           <td>BUY</td>
           <td>06-01-2020</td>
            <td>3740.0</td>
             <td>4177.6</td>
           <td style="color:rgb(0,179,0)"><b>+  11.70</b></td>
        </tr>
													</tbody>
												</table>
											</div>
									</div>
									</div>

									<div class="item">
										<div class="box-header with-border" align="center">
											<h3 class="box-title">
												<a href="#" style="color: green;"><b>SIX MONTHS
														ALGORITHMIC EFFICACY</b></a> <a class="left carousel-control"
													href="#myCarousel" data-slide="prev"> <span
													class="glyphicon glyphicon-chevron-left"></span> <span
													class="sr-only">Previous</span></a> <a
													class="right carousel-control" href="#myCarousel"
													data-slide="next"> <span
													class="glyphicon glyphicon-chevron-right"></span> <span
													class="sr-only">Next</span>
												</a>
											</h3>
										</div>
										<div class="box-body">
											<div class="table-responsive">
												<table class="table no-margin">
													<thead>
														<tr>
															<th>Company Name</th>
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
	   <td>HATHWAY BHAWANI CABLETEL DATACOM LTD.</td>
           <td>STRONG BUY</td>
           <td>04-02-2020</td>
            <td>7.05</td>
             <td>24.7</td>
           <td style="color:rgb(0,179,0)"><b>+  250.35</b></td>
        </tr>

         <tr>
           <td>TATA COMMUNICATIONS LTD.</td>
           <td>BUY</td>
           <td>12-02-2020</td>
           <td>413.8</td>
             <td>816.55</td>
           <td style="color:rgb(0,179,0)"><b>+  97.33</b></td>
        </tr>

         <tr>
           <td>PAUSHAK LTD.</td>
           <td>BUY</td>
           <td>11-02-2020</td>
            <td>2563.0</td>
             <td>3935.0</td>
           <td style="color:rgb(0,179,0)"><b>+  53.53</b></td>
        </tr>

         <tr>
           <td>POLYPLEX CORPORATION LTD.</td>
           <td>BUY</td>
           <td>13-02-2020</td>
            <td>537.5</td>
             <td>767.0</td>
           <td style="color:rgb(0,179,0)"><b>+  42.70</b></td>
        </tr>

         <tr>
           <td>ROSSELL INDIA LTD.</td>
           <td>BUY</td>
           <td>05-02-2020</td>
            <td>65.9</td>
             <td>92.85</td>
           <td style="color:rgb(0,179,0)"><b>+  40.90</b></td>
        </tr>


													</tbody>
												</table>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>


					</div>


					<div class="col-sm-6 col-md-4">

						<div class="box">
							<div class="box-header with-border" align="center">
								<h3 class="box-title"
									style="color: navy; font-weight: bold; margin-top: 0px;"
									align="center">
									<u>Equityjudge Offers</u>
								</h3>
							</div>
							<!-- /.box-header -->
							<div class="box-body" style="min-height: 240px">
								<ul style="font-size: medium; font-weight: bold;" type="square">
									<li>Suggestions generated by algorithms based on pattern
										recognition techniques.</li>
									<li>Estimated success rate of our prediction is 80-100%.</li>
									<li>Records of Portfolio for the subscriber is supported
										up to capital gain calculation.</li>
									<li>Suggestion can be used for buy/sell/hold decision even
										by experts.</li>
									<li>Every day new highlights are generating after market
										hours.</li>
									<li>Suggestion are generated daily on all listed stock.</li>
								</ul>
							</div>
						</div>
					</div>

				</div>
			</div>


			<div class="row col-sm-12 col-md-12">
				<hr>
				<p align="justify" style="color: gray; font-size: 15px">
					<i class="glyphicon glyphicon-hand-right"></i>
					&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; We believe this platform will
					fill the vital gap in the available options to the investors. It
					operates purely on in-house developed computer algorithms. These
					are predictive algorithms developed on pattern recognition
					techniques.
				</p>
				<%-- <marquee scrollamount="15" direction="down" behavior="alternate">
			<marquee scrollamount="15" direction="right">
			<img src="<c:url value="/resources/images/bull.gif"/>"/></marquee>
			</marquee> --%>
			
				<hr>
				<script async
					src="//pagead2.googlesyndication.com/pagead/js/adsbygoogle.js"></script>
				<!-- Below Header -->
				<ins class="adsbygoogle" style="display: block"
					data-ad-client="ca-pub-2771723368908519" data-ad-slot="6802850383"
					data-ad-format="auto"></ins>
				<script>
					(adsbygoogle = window.adsbygoogle || []).push({});
				</script>
				<hr />
			</div>
			<div class="row">
				<div class="col-sm-12 col-md-12">
					<div class="col-md-6">
						<div class="panel with-nav-tabs panel-default">
							<div class="panel-heading">
								<ul class="nav nav-tabs responsive">
									<li class="active"><a href="#gainer" data-toggle="tab">Top
											Gainer </a></li>
									<li><a href="#loser" data-toggle="tab">Top Loser</a></li>
									<li><a href="#turnover" data-toggle="tab">Top TurnOver</a></li>
								</ul>
							</div>

							<div class="panel-body">
								<div class="tab-content">
									<div class="tab-pane fade in active" id="gainer">
										<div class="table-responsive clearfix">
											<h5 align="right"
												style="margin-top: 0px; margin-bottom: -5px; color: gray; font-weight: bold;">
												<u> <fmt:formatDate type="both" dateStyle="medium"
														timeStyle="short" pattern="dd-MM-yyyy hh:mm a"
														value="${Model.Gainer[0].auditDateTime }" />
												</u>
											</h5>
											<table class="table table-hover">
												<thead>
													<tr>
														<th><span>CompanyName</span></th>
														<th><span>Price</span></th>
														<th><span>Variation</span></th>
														<th><span>% Var.</span></th>
													</tr>
												</thead>
												<tbody>
													<c:forEach items="${Model.Gainer}" var="gainer">
														<tr>
															<td><a
																href="${pageContext.request.contextPath}/graphpattern/graph/selectCompnyDemo?companyName=${gainer.companyName }">${gainer.companyName }</a></td>
															<td style="color: black;" align="center">${gainer.current_Value}</td>
															<td style="color: green;" align="center">+${gainer.chang_points}</td>
															<td style="color: green;" align="center">+${gainer.change_per}</td>
														</tr>
													</c:forEach>
												</tbody>
											</table>
										</div>
									</div>

									<div class="tab-pane fade" id="loser">
										<div class="table-responsive clearfix">
											<h5 align="right"
												style="margin-top: 0px; margin-bottom: -5px; color: gray; font-weight: bold;">
												<u><fmt:formatDate type="both" dateStyle="medium"
														timeStyle="short" pattern="dd-MM-yyyy hh:mm a"
														value="${Model.Gainer[0].auditDateTime }" /></u>
											</h5>
											<table class="table table-hover">
												<thead>
													<tr>
														<th><span>CompanyName</span></th>
														<th><span>Price</span></th>
														<th><span>Variation</span></th>
														<th><span>% Var.</span></th>
													</tr>
												</thead>
												<tbody>
													<c:forEach items="${Model.Loser}" var="loser">
														<tr>
															<td><a
																href="${pageContext.request.contextPath}/graphpattern/graph/selectCompnyDemo?companyName=${loser.companyName }">${loser.companyName }</a></td>
															<td style="color: black;" align="center">${loser.current_Value}</td>
															<td style="color: red;" align="center">${loser.chang_points}</td>
															<td style="color: red;" align="center">${loser.change_per}</td>
														</tr>
													</c:forEach>
												</tbody>
											</table>
										</div>
									</div>

									<div class="tab-pane fade" id="turnover">
										<div class="table-responsive clearfix">
											<h5 align="right"
												style="margin-top: 0px; margin-bottom: -5px; color: gray; font-weight: bold;">
												<u><fmt:formatDate type="both" dateStyle="medium"
														timeStyle="short" pattern="dd-MM-yyyy hh:mm a"
														value="${Model.Gainer[0].auditDateTime }" /></u>
											</h5>
											<table class="table table-hover">
												<thead>
													<tr>
														<th><span>CompanyName</span></th>
														<th><span>Price</span></th>
														<th><span>TurnOver(Cr.)</span></th>
														<th><span>Volume</span></th>
													</tr>
												</thead>
												<tbody>
													<c:forEach items="${Model.TurnOver}" var="turnover">
														<tr>
															<td><a
																href="${pageContext.request.contextPath}/graphpattern/graph/selectCompnyDemo?companyName=${turnover.companyName }">${turnover.companyName }</a></td>
															<td style="color: black;" align="center">${turnover.current_Value}</td>
															<td style="color: black;" align="center">${turnover.turnOver}</td>
															<td style="color: black;" align="center">${turnover.volume}</td>
														</tr>
													</c:forEach>
												</tbody>
											</table>
										</div>
									</div>

								</div>
							</div>
						</div>
					</div>



				<div class="col-md-6"
						style="border: 2px solid grey; border-radius: 5px; width: 450px; margin-left: 70px">
						<h4 align="center" style="margin-bottom: -15px">
							<i class="fa fa-line-chart fa-3X" aria-hidden="true"></i> MARKET
							INDICES
						</h4>
						<hr>
						<h5 style="margin-bottom: -15px; margin-top: -15px">
							<font color="blue"><a
								href="${pageContext.request.contextPath}/graphpattern/graph/selectCompnyDemo?companyName=${CompnyLiveBO.companyName }">${CompnyLiveBO.companyName}</a></font>
							: ${CompnyLiveBO.current_Value }
							<c:if test="${CompnyLiveBO.chang_points <=0 }">
								<font color="red">[&#9660;${CompnyLiveBO.chang_points }(${CompnyLiveBO.change_per }%)]</font>
							</c:if>
							<c:if test="${CompnyLiveBO.chang_points >0 }">
								<font color="green">[&#9650;${CompnyLiveBO.chang_points }(${CompnyLiveBO.change_per }%)]</font>
							</c:if>
						</h5>
						<hr style="margin-bottom: 0px;">

						<div class="panel panel-default col-sm-12 col-md-12">
							<div class="col-sm-12 col-md-12"
								style="height: 248px; width: 80%;">
								<nvd3 options="options" data="data"
									class="with-3d-shadow with-transitions" />

							</div>
							<div class="col-sm-12 col-md-12">
								<table class="table table-responsive">
									<tr>

										<td style="font-size: 12px;" ng-repeat="option in optionss"><input
											ng-change="changetoma()" ng-disabled="mv" type="checkbox"
											ng-model="option.value">{{option.name}}</td>

										<td>
											<button type="button" ng-click="passCompanyNameMain(-3)"
												class="btn btn-xs">GO</button>
										</td>

									</tr>

								</table>
							</div>
						</div>

					</div>









				</div>
			</div>

		</div>
	</div>
</body>
</html>
