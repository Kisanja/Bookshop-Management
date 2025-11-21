<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<%@page isELIgnored="false" %>    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
	<style>
		@import url('https://fonts.googleapis.com/css2?family=Edu+AU+VIC+WA+NT+Arrows:wght@400..700&display=swap');
		@import url('https://fonts.googleapis.com/css2?family=Edu+AU+VIC+WA+NT+Arrows:wght@400..700&family=Oxygen:wght@300;400;700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
        body {
            margin: 0;
            padding: 0;
            background-size: cover;
            color: white;
        }
        .title {
            text-align: center;
            padding: 3px 0 12px;
        }
        .head1 {
        	color: black;
        	font-size: 50px;
            text-align: center;
            margin-top: 20px;
            font-family: "Edu AU VIC WA NT Arrows", cursive;
  			font-optical-sizing: auto;
  			font-weight: <weight>;
  			font-style: normal;
        }
        .container{
            width: 50%;
            height: 400px;
            background: #fff;
            margin: 0 auto;
            border: 2px solid #fff;
            box-shadow: 0 15px 40px rgba(0,0,0,.5);
        }
        .container .left {
            float: left;
            width: 50%;
            height: 400px;
            background: url(img/bookimage4.jpg);
            background-size: cover;
            box-sizing: border-box;
        }
        .container .right {
            float: right;
            width: 50%;
            height: 400px;
            box-sizing: border-box;
            background-color: #f0f0f0;
        }
        #usernameemail {
            width: 300px;
            height: 30px;
            border-radius: 10px;
            border: 2px solid blue;
            margin-top: 80px;
            padding: 5px;
            font-family: "PT Sans", sans-serif;
			font-weight: 700;
			font-style: normal;
        }
        #password {
            width: 300px;
            height: 30px;
            border-radius: 10px;
            border: 2px solid blue;
            margin-bottom: 20px;
            margin-top: 10px;
            padding: 5px;
            font-family: "PT Sans", sans-serif;
			font-weight: 700;
			font-style: normal;
        }
        .reset {
            color: white;
            background-color: black;
            width: 100px;
            height: 30px;
            border: none;
            border-radius: 9px;
            cursor: pointer;
            transition: 0.7s;
        }
        .Login {
            color: white;
            background-color: blue;
            width: 100px;
            height: 30px;
            border: none;
            border-radius: 9px;
            cursor: pointer;
            transition: 0.7s;
        }
        .reset:hover, .Login:hover {
            background-color: white;
            color: black;
            font-weight: bold;
        }
        .reset:active, .Login:active {
            opacity: 0.9;
            background-color: red;
        }
        .para1 {
            margin-top: 30px;
            font-family: 'Open Sans', 'Helvetica Neue', sans-serif;
            color: black;
        }
        .link1 {
            font-family: Roboto;
            text-decoration: none;
            color: orange;
        }
        .link1:hover {
        	color:red;
        }
        .head5 {
        	color: green;
        	text-align: center;
        	font-size: 20px;
        }
    </style>
</head>
<body>
	
	<div class="title"><h2 class="head1">Login to KP Online Book Store</h2></div><br><br>
	
	<c:if test="${not empty failedMsg}">
		<h5 class="head5">${failedMsg}</h5>
		<c:remove var="failedMsg" scope="session" />
	</c:if>
	
	<c:if test="${not empty succMsg}">
		<h5 class="head5">${succMsg}</h5>
		<c:remove var="succMsg" scope="session" />
	</c:if>
	
    <div class="container">
        <div class="left"></div>
        <div class="right">
            <div class="form">
                <form action="LoginServlet" method="post" autocomplete="off">
                <center><input type="email" name="email" id="usernameemail" required value="" placeholder="Enter Email"><center><br>
                <center><input type="password" name="password" id="password" required value="" placeholder="Enter Password"><center><br>
                <button type="reset" class="reset">Reset</button> 
                <button type="submit" name="submit" class="Login">Login</button>
                <p class="para1">Do not have an account? <a class="link1" href="register.jsp">Let's Register</a> </p>
                </form>
            </div>
        </div>
    </div> 
</body>
</html>