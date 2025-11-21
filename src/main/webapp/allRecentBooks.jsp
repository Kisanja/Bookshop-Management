<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.DB.DBConnection" %>
<%@ page import="com.Util.BookDtls" %>     
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Recent Books</title>
<style>
	@import url('https://fonts.googleapis.com/css2?family=Edu+AU+VIC+WA+NT+Arrows:wght@400..700&family=Oxygen:wght@300;400;700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&family=Parkinsans:wght@300..800&display=swap');
    @import url('https://fonts.googleapis.com/css2?family=Anton+SC&family=Edu+AU+VIC+WA+NT+Arrows:wght@400..700&family=Oxygen:wght@300;400;700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&family=Parkinsans:wght@300..800&family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap');
    body {
        background-color: #f0f0f0; /* Light gray background */
        font-family: Arial, sans-serif;
        margin: 0;
    }
    
    .container {
        width: 100%;
        max-width: 1200px;
        margin: 0 auto;
    }
    
    .book-card {
        width: 21%;
        margin: 1%;
        float: left;
        background-color: #ffffff;
        border: 1px solid #ddd;
        border-radius: 5px;
        padding: 10px;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    }
    
    .book-cover {
        width: 100%;
        height: 250px;
        object-fit: cover;
        border-radius: 5px;
    }
    
    .book-info {
        padding: 10px 0;
        text-align: center;
    }
    
    .book-title {
        font-size: 16px;
        margin: 5px 0;
        color: #333;
        font-family: "Parkinsans", sans-serif;
	    font-optical-sizing: auto;
	    font-weight: <weight>;
	    font-style: normal;
    }
    
    .book-author, .book-status, .book-price {
        font-size: 14px;
        margin: 5px 0;
        color: #666;
    }
    
    .book-price {
        font-weight: bold;
        color: #007bff;
    }
    
    .button-container {
        text-align: center;
        margin-top: 10px;
    }
    
    .btn {
        display: inline-block;
        padding: 5px 10px;
        margin: 0 5px;
        border: none;
        border-radius: 3px;
        cursor: pointer;
        font-size: 14px;
        text-decoration: none;
    }
    
    .btn-view {
        background-color: #28a745;
        color: white;
    }
    
    .btn-cart {
        background-color: #007bff;
        color: white;
    }
    
    /* Clearfix */
    .clearfix::after {
        content: "";
        clear: both;
        display: table;
    }
    
    /* Responsive design for smaller screens */
    @media (max-width: 1200px) {
        .book-card {
            width: 23%;
        }
        .book-card:nth-child(5n+1) {
            clear: none;
        }
        .book-card:nth-child(4n+1) {
            clear: both;
        }
    }
    
    @media (max-width: 992px) {
        .book-card {
            width: 31.33%;
        }
        .book-card:nth-child(4n+1) {
            clear: none;
        }
        .book-card:nth-child(3n+1) {
            clear: both;
        }
    }
    
    @media (max-width: 768px) {
        .book-card {
            width: 48%;
        }
        .book-card:nth-child(3n+1) {
            clear: none;
        }
        .book-card:nth-child(2n+1) {
            clear: both;
        }
    }
    
    .headtwo {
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
    
    <h2 class="headtwo">All Recent Books</h2>
    
    <div class="container clearfix">
        <%
            BookDAOImpl dao2 = new BookDAOImpl(DBConnection.getConnection());
            List<BookDtls> list1 = dao2.getAllRecentBooks();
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
                        <button class="btn btn-cart">Add to Cart</button>
                    </div>
                </div>
            </div>
        <%      
            }
        %>
    </div>
    <%@include file="footer.jsp"%>
</body>
</html>