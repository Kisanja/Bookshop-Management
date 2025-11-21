<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
    <title>Book Display</title>
    <style>
    @import url('https://fonts.googleapis.com/css2?family=Edu+AU+VIC+WA+NT+Arrows:wght@400..700&family=Oxygen:wght@300;400;700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&family=Parkinsans:wght@300..800&display=swap');
    @import url('https://fonts.googleapis.com/css2?family=Anton+SC&family=Edu+AU+VIC+WA+NT+Arrows:wght@400..700&family=Oxygen:wght@300;400;700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&family=Parkinsans:wght@300..800&family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap');
    body {
        font-family: 'Arial', sans-serif;
        background-color: #f0f4f8;
        margin: 0;
        padding: 20px;
    }

    h2 {
        text-align: center;
        color: #2c3e50;
        font-size: 28px;
        margin-bottom: 30px;
    }

    .container {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        gap: 20px;
        max-width: 1200px;
        margin: 0 auto;
    }

    .book-card {
        background-color: white;
        border-radius: 8px;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        overflow: hidden;
        width: calc(25% - 20px);
        min-width: 200px;
        transition: transform 0.3s ease;
    }

    .book-card:hover {
        transform: translateY(-5px);
    }

    .book-cover {
        width: 90%;
        height: 260px;
        object-fit: cover;
        margin-left: 15px;
        margin-top: 10px;
        border-radius: 8px;
    }

    .book-info {
        padding: 15px;
    }

    .book-title {
        margin: 0 0 10px 0;
        font-size: 18px;
        color: #34495e;
        font-family: "Parkinsans", sans-serif;
	    font-optical-sizing: auto;
	    font-weight: <weight>;
	    font-style: normal;
    }

    .book-author, .book-status {
        margin: 0 0 5px 0;
        font-size: 14px;
        color: #7f8c8d;
    }

    .book-price {
        margin: 10px 0;
        font-size: 18px;
        font-weight: bold;
        color: #e74c3c;
    }

    .button-container {
        display: flex;
        justify-content: space-between;
        margin-top: 15px;
    }

    .btn {
        padding: 8px 12px;
        border: none;
        border-radius: 4px;
        font-size: 14px;
        cursor: pointer;
        transition: background-color 0.3s ease;
        text-transform: uppercase;
        font-weight: bold;
    }

    .btn-view {
        background-color: #3498db;
        color: white;
    }

    .btn-view:hover {
        background-color: #2980b9;
    }

    .btn-cart {
        background-color: #2ecc71;
        color: white;
    }

    .btn-cart:hover {
        background-color: #27ae60;
    }

    @media (max-width: 1000px) {
        .book-card {
            width: calc(33.333% - 20px);
        }
    }

    @media (max-width: 768px) {
        .book-card {
            width: calc(50% - 20px);
        }
    }

    @media (max-width: 480px) {
        .book-card {
            width: 100%;
        }
    }
    
    .view {
    	background-color: red;
    	color: black;
    	width: 100px;
    	height: 30px;
    	border-radius: 8px;
    	cursor: pointer;
    	border: none;
    	margin-top: 30px;
    	margin-left: 705px;
    	margin-bottom: 30px;
    }
    .view:hover {
    	background-color: blue;
    }
    
    h2 {
    	text-align: center;
    	font-family: "Poppins", sans-serif;
	    font-weight: 600;
	    font-style: normal;
	    font-size: 30px;
    }
   
    
    </style>
</head>
<body>
	<%@include file="navBarUser.jsp"%>
	<%
		User u = (User)session.getAttribute("userobj"); 
			
	%>
	<h2>Recent Books</h2>
	
	<div class="container">
    <%
        BookDAOImpl dao2 = new BookDAOImpl(DBConnection.getConnection());
        List<BookDtls> list1 = dao2.getRecentBooks();
        for(BookDtls b : list1) {
    %>
        <div class="book-card">
            <img src="images/<%=b.getPhotoName()%>" alt="<%=b.getBookName()%>" class="book-cover">
            <div class="book-info">
                <h3 class="book-title"><%=b.getBookName()%></h3>
                <p class="book-author">by <%=b.getAuthor()%></p>
                <p class="book-status"><%=b.getBookCategory()%></p>
                <p class="book-price">LKR <%=b.getPrice()%></p>
                <div class="button-container">
                
                    <a href="viewBookDetails.jsp?bid=<%=b.getBookId()%>"><button class="btn btn-view">View More</button></a>
                    <%if(u==null) {   	
	                %>
	                	<a href="login.jsp"><button class="btn btn-cart">Add to Cart</button></a>
	                <%
	                } else {
	                %>
	                	<a href="CartServlet?bookId=<%=b.getBookId()%>&&userId=<%=u.getId()%>"><button class="btn btn-cart">Add to Cart</button></a>
	                <%
	                }
	                %>
                </div>
            </div>
        </div>
    <%      
        }
    %>
    
    </div>
	<a href="allRecentBooks.jsp"><button class="view">View All</button></a> 
	
    <h2>New Books</h2>
    
    <div class="container">
    <%
        BookDAOImpl dao = new BookDAOImpl(DBConnection.getConnection());
        List<BookDtls> list = dao.getNewBook();
        for(BookDtls b : list) {
    %>
        <div class="book-card">
            <img src="images/<%=b.getPhotoName()%>" alt="<%=b.getBookName()%>" class="book-cover">
            <div class="book-info">
                <h3 class="book-title"><%=b.getBookName()%></h3>
                <p class="book-author">by <%=b.getAuthor()%></p>
                <p class="book-status"><%=b.getBookCategory()%></p>
                <p class="book-price">LKR <%=b.getPrice()%></p>
                <div class="button-container">
                    <a href="viewBookDetails.jsp?bid=<%=b.getBookId()%>"><button class="btn btn-view">View More</button></a>
                    <%if(u==null) {   	
	                %>
	                	<a href="login.jsp"><button class="btn btn-cart">Add to Cart</button></a>
	                <%
	                } else {
	                %>
	                	<a href="CartServlet?bookId=<%=b.getBookId()%>&&userId=<%=u.getId()%>"><button class="btn btn-cart">Add to Cart</button></a>
	                <%
	                }
	                %>
                </div>
            </div>
        </div>
    <%      
        }
    %>
     
    </div>
    <a href="newAllBooks.jsp"><button class="view">View All</button></a> 
    <%@include file="footer.jsp"%>
    
    
</body>
</html>