<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.Util.Cart" %>  
<%@ page import="java.util.List" %>
<%@ page import="com.DAO.CartDAOImpl" %>
<%@ page import="com.DB.DBConnection" %>   
<%@ page import="com.Util.User" %> 
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Cart</title>
<style>
    body {
        font-family: 'Arial', sans-serif;
        background-color: #f4f4f4;
        margin: 0;
        padding: 0;
        color: #333;
    }

    h2 {
        text-align: center;
        color: #2c3e50;
        margin-top: 30px;
    }

    .divone {
        display: flex;
        justify-content: space-between;
        max-width: 1200px;
        margin: 30px auto;
        background-color: #fff;
        border-radius: 8px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
        overflow: hidden;
    }

    .divtwo, .divthree {
        padding: 20px;
        width: 48%;
    }

    h4 {
        color: #2c3e50;
        border-bottom: 2px solid #3498db;
        padding-bottom: 10px;
        margin-bottom: 20px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
    }

    th, td {
        padding: 12px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }

    th {
        background-color: #3498db;
        color: white;
    }

    form {
        display: grid;
        gap: 15px;
    }

    input[type="text"], input[type="email"], select {
        width: 100%;
        padding: 10px;
        border: 1px solid #ddd;
        border-radius: 4px;
        box-sizing: border-box;
    }

    select {
        appearance: none;
        background-image: url('data:image/svg+xml;charset=US-ASCII,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20width%3D%22292.4%22%20height%3D%22292.4%22%3E%3Cpath%20fill%3D%22%23007CB2%22%20d%3D%22M287%2069.4a17.6%2017.6%200%200%200-13-5.4H18.4c-5%200-9.3%201.8-12.9%205.4A17.6%2017.6%200%200%200%200%2082.2c0%205%201.8%209.3%205.4%2012.9l128%20127.9c3.6%203.6%207.8%205.4%2012.8%205.4s9.2-1.8%2012.8-5.4L287%2095c3.5-3.5%205.4-7.8%205.4-12.8%200-5-1.9-9.2-5.5-12.8z%22%2F%3E%3C%2Fsvg%3E');
        background-repeat: no-repeat;
        background-position: right 10px top 50%;
        background-size: 12px auto;
    }

    label {
        font-weight: bold;
        color: #2c3e50;
    }

    @media (max-width: 768px) {
        .divone {
            flex-direction: column;
        }
        .divtwo, .divthree {
            width: 100%;
        }
    }
    
    .span1{
    	color: red;
    }
    .para11 {
    	color: green;
    	text-align: center;
    	margin-top: 10px;
    }
</style>
</head>
<body>

	<%@include file="navBarUser.jsp"%>
	
	<c:if test="${empty userobj}">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>
	
	<c:if test="${not empty succMsg}">
		<p class="para11">${succMsg}</p>
		
		<c:remove var="succMsg" scope="session"/>
	</c:if>
	<c:if test="${not empty failMsg}">
		<p class="para11">${failMsg}</p>
		
		<c:remove var="failMsg" scope="session"/>
	</c:if>
	
	<c:if test="${not empty addCart}">
		<div id="toast" class="para11"> ${addCart}</div>
		
		<c:remove var="addCart" scope="session"/>
	</c:if>
	
	<h2>Your Cart</h2>
	
	<div class="divone">
		<div class="divtwo">
			<h4>Your Selected Items</h4>
			<table>
				<tr>
					<th>Book Name</th>
					<th>Book Author</th>
					<th>Price</th>
					<th>Action</th>
				</tr>
				<%
					User u = (User)session.getAttribute("userobj");
					CartDAOImpl dao = new CartDAOImpl(DBConnection.getConnection());
					List<Cart> cart =dao.getBookByUser(u.getId());
					
					Double totalPrice=0.00;
					
					for(Cart c : cart) {
						totalPrice = c.getTotalPrice();
				%>
				<tr>
					<td><%=c.getBookName()%></td>
					<td><%=c.getAuthor()%></td>
					<td><%=c.getPrice()%></td>
					<td>
						<a href="RemoveBookServlet?bookId=<%=c.getBookId()%>&&userId=<%=c.getUserId()%>">Remove</a>
					</td>
				</tr>
				<% 	
						
					}
				
				%>
				<tr>
					<td><span class="span1">Total Price</span></td>
					<td></td>
					<td><strong><%=totalPrice%></strong></td>
					<td></td>
				</tr>
				
			</table>
		</div>
		<div class="divthree">
			<h4>Your Personal Info</h4>
			<form action="OrderServlet" method="post">
				<input type="hidden" value="${userobj.id}" name="id">
				
				<label for="name">Name:</label>
				<input type="text" id="name" value="${userobj.name}" placeholder="Enter your name" name="username">
				
				<label for="email">Email:</label>
				<input type="email" id="email" value="${userobj.email}" placeholder="Enter your email" name="email">
				
				<label for="mobile">Mobile Number:</label>
				<input type="text" id="mobile" value="${userobj.phoneNumber}" placeholder="Enter your mobile number" name="phoneNumber">
				
				<label for="address1">Address Line 1:</label>
				<input type="text" id="address1" placeholder="Enter your address" name="address1">
				
				<label for="address2">Address Line 2:</label>
				<input type="text" id="address2" placeholder="Enter additional address info" name="address2">
				
				<label for="city">City:</label>
				<input type="text" id="city" placeholder="Enter your city" name="city">
				
				<label for="country">Country:</label>
				<input type="text" id="country" placeholder="Enter your country" name="country">
				
				<label for="zip">ZIP:</label>
				<input type="text" id="zip" placeholder="Enter your ZIP code" name="ZIP">
				
				<label for="payment">Payment Method:</label>
				<select id="payment" name="paymentType">
					<option value="notSelected">--Select--</option>
					<option value="cod">Cash On Delivery</option>
				</select>
				
				<input type="submit" value="Order Now">
				<a href="index.jsp"><button>Cancel</button></a>
			</form>
		</div>
	</div>
	<%@include file="footer.jsp"%>
</body>
</html>

