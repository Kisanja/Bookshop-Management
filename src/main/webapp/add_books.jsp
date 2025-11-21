<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        line-height: 1.6;
        margin: 0;
        background-color: #f0f2f5;
        color: #333;
    }
    h2 {
        color: #1a73e8;
        font-size: 30px;
        margin-bottom: 20px;
        text-align: center;
    }
    form {
        background-color: #ffffff;
        padding: 30px;
        border-radius: 8px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        max-width: 500px;
        margin: 0 auto;
    }
    input[type="text"], input[type="number"], select, input[type="file"] {
        width: 100%;
        padding: 12px;
        margin-bottom: 20px;
        border: 1px solid #ddd;
        border-radius: 4px;
        box-sizing: border-box;
        font-size: 16px;
    }
    select {
        appearance: none;
        background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' fill='%23333' viewBox='0 0 16 16'%3E%3Cpath d='M8 12L1 5h14z'/%3E%3C/svg%3E");
        background-repeat: no-repeat;
        background-position: right 12px center;
    }
    input[type="submit"] {
        background-color: #1a73e8;
        color: white;
        padding: 12px 20px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 16px;
        transition: background-color 0.3s;
        width: 150px;
        margin-left: 170px;
    }
    input[type="submit"]:hover {
        background-color: #155db1;
    }
    p {
        padding: 15px;
        border-radius: 4px;
        margin-bottom: 20px;
    }
    .success {
        background-color: #e6f4ea;
        color: #137333;
        border: 1px solid #137333;
    }
    .error {
        background-color: #fce8e6;
        color: #c5221f;
        border: 1px solid #c5221f;
    }
    label {
        display: block;
        margin-bottom: 8px;
        color: #5f6368;
    }
</style>
<body>
	<%@include file="NavBar.jsp" %>
	
	<c:if test="${empty userobj}">
		<c:redirect url="login.jsp" />
	</c:if>

	<h2>Add Books to the Web Store</h2>
	
	<c:if test="${not empty succMsg}">
		<p>${succMsg}</p>
		<c:remove var="succMsg" scope="session"/>
	</c:if>
	
	<c:if test="${not empty failMsg}">
		<p>${failMsg}</p>
		<c:remove var="failMsg" scope="session"/>
	</c:if>
	
	<form action="BooksAdd" method="post" enctype="multipart/form-data">
		Book name : <input type="text" name="bname"> <br><br>
		Author name : <input type="text" name="author"><br><br>
		Price : <input type="number" name="price"><br><br>
		Book Category : 
		<select id="inputState" name="categories">
			<option selected>---Select---</option>
			<option value="New">New Book</option>
			<option value="Whale_Sale">Whale Sale</option>
		</select> <br><br>
		Book Status : 
		<select id="inputState" name="status">
			<option selected>---Select---</option>
			<option value="Active">Active</option>
			<option value="Inactive">Inactive</option>
		</select> <br><br>
		Upload photo : <input type="file" name="bimg"><br><br>
		
		<input type="submit" value="Submit">
		
	</form>
	
	<%@include file="footer.jsp" %>
</body>
</html>