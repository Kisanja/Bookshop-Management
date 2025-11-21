<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<%@page isELIgnored="false" %>     
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Home Page</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }
    
    body {
        font-family: Arial, sans-serif;
        line-height: 1.6;
        background-color: #f4f4f4;
        color: #333;
    }
    
    .container {
        width: 80%;
        margin: auto;
        overflow: hidden;
        padding: 20px;
    }
    
    h1 {
        text-align: center;
        color: #2c3e50;
        margin: 20px 0;
        font-size: 2.5em;
    }
    
    .admin-panel {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        gap: 20px;
        margin-top: 30px;
    }
    
    .admin-button {
        display: inline-block;
        background: #3498db;
        color: #fff;
        padding: 15px 25px;
        text-decoration: none;
        border-radius: 5px;
        transition: background-color 0.3s ease;
        font-size: 1em;
        border: none;
        cursor: pointer;
    }
    
    .admin-button:hover {
        background: #2980b9;
    }
    
    .logout-button {
        background: #e74c3c;
    }
    
    .logout-button:hover {
        background: #c0392b;
    }
    
    @media (max-width: 768px) {
        .container {
            width: 95%;
        }
        
        h1 {
            font-size: 2em;
        }
        
        .admin-button {
            width: 100%;
            text-align: center;
        }
    }
</style>
</head>
<body>
    <%@include file="NavBar.jsp" %>
    
    <c:if test="${empty userobj}">
        <c:redirect url="login.jsp" />
    </c:if>
    
    <div class="container">
        <h1>Admin Home Page</h1>
        <div class="admin-panel">
            <a href="add_books.jsp" class="admin-button">Add Books</a>
            <a href="allBooks.jsp" class="admin-button">View Books</a>
            <a href="adminOrder.jsp" class="admin-button">Order Books</a>
            <a href="LogOutServlet" class="admin-button logout-button">Log Out</a>
        </div>
    </div>
    
    <%@include file="footer.jsp" %>    
</body>
</html>