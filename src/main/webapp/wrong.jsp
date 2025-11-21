<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Success</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            line-height: 1.6;
            color: #333;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .container {
            max-width: 800px;
            margin: 2rem auto;
            padding: 2rem;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        h1 {
            color: #2c3e50;
            text-align: center;
            margin-bottom: 1rem;
        }
        .message {
            text-align: center;
            font-size: 1.1rem;
            margin-bottom: 2rem;
        }
        .button-group {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 1rem;
        }
        .button {
            display: inline-block;
            padding: 0.8rem 1.5rem;
            background-color: #3498db;
            color: #fff;
            text-decoration: none;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        .button:hover {
            background-color: #2980b9;
        }
    </style>
</head>
<body>
    <%@include file="navBarUser.jsp"%>
    
    <div class="container">
        <h1>Thank You! Your Order is Successful</h1>
        <p class="message">Your order will be delivered to you within 7 working days.</p>
        
        <div class="button-group">
            <a href="index.jsp" class="button">Back to Home</a>
            <a href="settings.jsp" class="button">My Profile</a>
            <a href="MyOrder.jsp" class="button">My Orders</a>
            <a href="" class="button">Help Center</a>
        </div>
    </div>
    
    <%@include file="footer.jsp"%>
</body>
</html>

