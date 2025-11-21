<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.DB.DBConnection" %>
<%@ page import="com.Util.BookDtls" %>      
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Details</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
    	@import url('https://fonts.googleapis.com/css2?family=Anton+SC&family=Edu+AU+VIC+WA+NT+Arrows:wght@400..700&family=Oxygen:wght@300;400;700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&family=Parkinsans:wght@300..800&family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&family=Roboto+Mono:ital@0;1&display=swap');
        body {
            font-family: Arial, sans-serif;
            line-height: 1.6;
            color: #333;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 1000px;
            margin: 2rem auto;
            padding: 2rem;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            display: flex;
            flex-wrap: wrap;
        }
        .firstDiv {
            flex: 1;
            min-width: 300px;
            padding: 1rem;
        }
        .firstDiv img {
            width: 240px;
            height: 300px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            object-fit: cover;
            max-height: 400px;
        }
        .firstDiv h4 {
            margin: 0.5rem 0;
            color: #555;
        }
        .secondDiv {
            flex: 2;
            min-width: 300px;
            padding: 1rem;
        }
        .secondDiv h2 {
            color: red;
            margin-bottom: 2rem;
            font-family: "Roboto Mono", monospace;
			font-optical-sizing: auto;
			font-weight: 600;
			font-style: normal;
			font-size: 30px;
			margin-top: -10px;
        }
        .mainDev {
            display: flex;
            justify-content: space-around;
            margin-bottom: 2rem;
            gap: 1rem;
        }
        .thirdDev, .fourthDev, .fifthDev {
            text-align: center;
            padding: 1rem;
            background-color: #f8f9fa;
            border-radius: 8px;
            transition: transform 0.3s ease;
            flex: 1;
            max-width: 150px;
            margin-left: -50px;
        }
        .thirdDev:hover, .fourthDev:hover, .fifthDev:hover {
            transform: translateY(-5px);
        }
        .fa-solid {
            font-size: 2.5rem;
            margin-bottom: 0.5rem;
            color: #3498db;
        }
        .para1 {
            margin: 0;
            font-size: 0.9rem;
            color: #666;
        }
        .sixthDev {
            display: flex;
            gap: 1rem;
            margin-top: 50px;
            margin-left: 150px;
        }
        .sixthDev a {
            text-decoration: none;
        }
        .sixthDev button {
            padding: 0.8rem 1.5rem;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1rem;
            transition: background-color 0.3s ease;
        }
        .sixthDev button:first-child {
            background-color: #3498db;
            color: white;
        }
        .sixthDev button:last-child {
            background-color: #2ecc71;
            color: white;
        }
        .sixthDev button:hover {
            opacity: 0.9;
        }
        @media (max-width: 768px) {
            .container {
                flex-direction: column;
            }
            .mainDev {
                flex-direction: column;
                align-items: center;
            }
            .thirdDev, .fourthDev, .fifthDev {
                max-width: 100%;
            }
        }
    </style>
</head>
<body>
    <%@include file="NavBar.jsp"%>
    
    <%
        int bid = Integer.parseInt(request.getParameter("bid"));
        BookDAOImpl dao = new BookDAOImpl(DBConnection.getConnection());
        BookDtls b = dao.getBookById(bid);
    %>
    
    <div class="container">
        <div class="firstDiv">
            <img src="images/<%=b.getPhotoName()%>" alt="<%=b.getBookName()%>"> <br>
            <h4>Book Name: <%=b.getBookName()%></h4>
            <h4>Author Name: <%=b.getAuthor()%></h4>
            <h4>Category: <%=b.getBookCategory()%></h4>
            <h4>Price: LKR <%=b.getPrice()%></h4>
        </div>
        <div class="secondDiv">
            <h2><%=b.getBookName()%></h2>
            <div class="mainDev">
                <div class="thirdDev">
                    <i class="fa-solid fa-truck"></i>
                    <p class="para1">Cash on Delivery</p>
                </div>
                <div class="fourthDev">
                    <i class="fa-solid fa-medal"></i>
                    <p class="para1">100% Guarantee</p>
                </div>
                <div class="fifthDev">
                    <i class="fa-solid fa-rotate-left"></i>
                    <p class="para1">Book Return Accept</p>
                </div>
            </div>
            <div class="sixthDev">
                <a href="#"><button>Add To Cart</button></a>
                <a href="#"><button>Buy Now</button></a>
            </div>
        </div>
    </div>
    
    <%@include file="footer.jsp"%>
</body>
</html>

