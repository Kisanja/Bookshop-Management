<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<%@page isELIgnored="false" %>    
<%@ page import="java.util.List" %>
<%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.DB.DBConnection" %>
<%@ page import="com.Util.BookDtls" %>  
<%@ page import="com.Util.User" %> 
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit My Profile</title>
    <style>
        /* Reset default styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Arial', sans-serif;
            line-height: 1.6;
            background-color: #f0f4f8;
            color: #333;
        }

        .container {
            max-width: 600px;
            margin: 2rem auto;
            padding: 2rem;
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        h2 {
            font-size: 2rem;
            color: #2c3e50;
            margin-bottom: 1.5rem;
            text-align: center;
        }

        .classdiv1 {
            width: 100%;
        }

        form {
            display: flex;
            flex-direction: column;
        }

        input {
            margin-bottom: 1rem;
            padding: 0.8rem;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 1rem;
            transition: border-color 0.3s ease;
        }

        input:focus {
            outline: none;
            border-color: #3498db;
        }

        input::placeholder {
            color: #999;
        }

        .Login {
            background-color: #3498db;
            color: #ffffff;
            border: none;
            padding: 1rem;
            font-size: 1rem;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .Login:hover {
            background-color: #2980b9;
        }

        /* Responsive design */
        @media (max-width: 650px) {
            .container {
                margin: 1rem;
                padding: 1rem;
            }

            h2 {
                font-size: 1.5rem;
            }

            input, .Login {
                font-size: 0.9rem;
            }
        }
        .head5 {
        	color: green;
        	text-align: center;
        }
        .head6 {
        	color: red;
        	text-align: center;
        }
    </style>
</head>
<body>
    <%@include file="navBarUser.jsp"%>
    
    <div class="container">
        <h2>Edit Profile</h2>
        
        <c:if test="${not empty failedMsg}">
			<h5 class="head5">${failedMsg}</h5>
			<c:remove var="failedMsg" scope="session" />
		</c:if>
	
		<c:if test="${not empty succMsg}">
			<h5 class="head6">${succMsg}</h5>
			<c:remove var="succMsg" scope="session" />
		</c:if>
        
        <div class="classdiv1">
            <form action="UpdateProfileServlet" method="post" autocomplete="off">
            	<input type="hidden" value="${userobj.id}" name="id">
                <input type="text" name="fname" id="name" required placeholder="Enter your Name" value="${userobj.name}">
                <input type="email" name="email" id="email" required placeholder="Enter your Email" value="${userobj.email}">
                <input type="tel" name="phoneNumber" id="phoneNumber" required placeholder="Enter your Phone Number" value="${userobj.phoneNumber}">
                <input type="password" name="password" id="password" required placeholder="Enter your Password">
                <button type="submit" name="submit" class="Login">Update</button>
            </form>
        </div>
    </div>
    
    <%@include file="footer.jsp"%>
</body>
</html>