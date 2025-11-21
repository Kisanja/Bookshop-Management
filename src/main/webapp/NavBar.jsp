<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<%@page isELIgnored="false" %>     
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Website</title>
<style>
  header {
    background: linear-gradient(to right, #9333ea, #4f46e5);
    padding: 1rem;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  }
  nav {
    max-width: 1200px;
    margin: 0 auto;
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: center;
  }
  .logo {
    color: white;
    font-size: 1.5rem;
    font-weight: bold;
    text-decoration: none;
  }
  .nav-buttons {
    display: flex;
    gap: 0.5rem;
  }
  .nav-button {
    display: inline-block;
    padding: 0.5rem 1rem;
    color: white;
    background-color: rgba(255, 255, 255, 0.1);
    border-radius: 0.25rem;
    transition: all 0.3s ease;
    font-weight: 500;
    text-decoration: none;
  }
  .nav-button:hover {
    background-color: rgba(255, 255, 255, 0.2);
    transform: translateY(-2px);
  }
  @media (max-width: 640px) {
    nav {
      flex-direction: column;
      align-items: stretch;
    }
    .nav-buttons {
      flex-direction: column;
      margin-top: 1rem;
    }
    .nav-button {
      text-align: center;
    }
  }
  .nav-container1 {
    background-color: #f3f4f6;
    padding: 10px 0;
    box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
    border-radius: 10px;
  }
  .nav-menu1 {
    display: flex;
    justify-content: center;
    list-style-type: none;
    margin: 0 auto;
    padding: 0;
    max-width: 1200px;
  }
  .nav-item1 {
    margin: 0 10px;
  }
  .nav-button1 {
    background-color: transparent;
    border: none;
    color: #4f46e5;
    padding: 10px 20px;
    text-align: center;
    text-decoration: none;
    display: inline-block;
    font-size: 16px;
    font-weight: 500;
    transition-duration: 0.3s;
    cursor: pointer;
    border-radius: 5px;
  }
  .nav-button1:hover {
    background-color: #e2e8f0;
    color: #3730a3;
  }
  .nav-button1:focus {
    outline: none;
    box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.3);
  }
  @media screen and (max-width: 600px) {
    .nav-menu1 {
      flex-direction: column;
      align-items: center;
    }
    .nav-item1 {
      margin: 5px 0;
    }
  }
</style>
</head>
<body>
  <header>
    <nav>
      <a href="index.jsp" class="logo">KP Online Book Store</a>
      <div class="nav-buttons">
      <c:if test="${not empty userobj}">
      	<a class="nav-button">${userobj.name}</a>
      	<a href="LogOutServlet" class="nav-button">LogOut</a>
      </c:if>
      <c:if test="${empty userobj}">
      	<a href="login.jsp" class="nav-button">Login</a>
      	<a href="register.jsp" class="nav-button">Register</a>
      </c:if>  
        
        <a href="about.jsp" class="nav-button">About</a>
        <a href="services.jsp" class="nav-button">Services</a>
        <a href="contact.jsp" class="nav-button">Contact</a>
      </div>
    </nav>
  </header>

  <nav class="nav-container1">
    <ul class="nav-menu1">
      <li class="nav-item1">
        <a href="index.jsp" class="nav-button1">Home</a>
      </li>
      <li class="nav-item1">
        <a href="#" class="nav-button1">All Books</a>
      </li>
      <li class="nav-item1">
        <a href="allRecentBooks.jsp" class="nav-button1">Recent Books</a>
      </li>
      <li class="nav-item1">
        <a href="newAllBooks.jsp" class="nav-button1">New Books</a>
      </li>
    </ul>
  </nav>

</body>
</html>

