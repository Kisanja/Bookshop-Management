<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EBook Register</title>
</head>
	<style>
		
		@import url('https://fonts.googleapis.com/css2?family=Edu+AU+VIC+WA+NT+Arrows:wght@400..700&display=swap');
		@import url('https://fonts.googleapis.com/css2?family=Edu+AU+VIC+WA+NT+Arrows:wght@400..700&family=Oxygen:wght@300;400;700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
         body {
            margin: 0;
            padding: 0;
            background-size: cover;
            background-color: #f0f0f0;
        }
        .header1 {
            text-align: center;
            padding: 50px 0 20px;
        }
        .header1, .head1 {
            font-size: 40px;
           	font-family: "Edu AU VIC WA NT Arrows", cursive;
  			font-optical-sizing: auto;
  			font-weight: <weight>;
  			font-style: normal;
            word-spacing: 5px;
            text-transform: uppercase;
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
            float: right;
            width: 50%;
            height: 400px;
            background: url(img/bookimage3.jpg);
            background-size: cover;
            box-sizing: border-box;
        }
        .container .right {
            float: left;
            width: 50%;
            height: 400px;
            box-sizing: border-box;
            background-color: white;
            text-align: center;
        }
       #name, #email, #password, #phoneNumber {
        width: 300px;
        height: 27px;
        border-radius: 10px;
        border: 2px solid blue;
        font-weight: bold;
        padding: 5px;
        margin-top: 20px;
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
            margin-top: 20px;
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
        
    </style>
<body>
	
	<c:if test="${not empty succMsg}">
		<p>${succMsg}</p>
		<c:remove var="succMsg" scope="session"/>
	</c:if>
	<c:if test="${not empty failMsg}">
		<p>${failMsg}</p>
		<c:remove var="failMsg" scope="session"/>
	</c:if>
	
	<div class="header1"><h2 class="head1">Register to KP Online book Store</h2></div>
        <div class="container">
            <div class="right">
                <form action="RegisterServlet" method="post" autocomplete="off">
                <br>
                    <input type="text" name="fname" id="name" required value="" placeholder="Enter your Name"> <br>
                    <input type="email" name="email" id="email" required value="" placeholder="Enter your Email"> <br>
                    <input type="number" name="phoneNumber" id="phoneNumber" required value="" placeholder="Enter your Phone Number"> <br>
                    <input type="password" name="password" id="password" required value="" placeholder="Enter your Password"> <br><br>
                    <input type="checkbox" name="check"> <label>Agree Terms & Conditions</label> <br><br>
                    <button type="reset" class="reset">Reset</button> 
                	<button type="submit" name="submit" class="Login">Register</button>
                </form>
                <p class="para1">Already Registered <a class="link1" href="login.jsp">Let's Login</a> </p>
            </div>
            <div class="left">

            </div>
        </div>
</body>
</html>