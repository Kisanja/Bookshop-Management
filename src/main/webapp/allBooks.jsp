<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<%@page isELIgnored="false" %>    
<%@ page import="java.util.List" %>
<%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.DB.DBConnection" %>
<%@ page import="com.Util.BookDtls" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Books</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        background-color: #f5f5f5;
    }

    h2 {
        color: #333;
        text-align: center;
        margin-bottom: 30px;
        font-size: 2em;
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    table {
        width: 95%;
        border-collapse: collapse;
        background-color: white;
        box-shadow: 0 1px 3px rgba(0, 0, 0, 0.2);
        border-radius: 8px;
        overflow: hidden;
        margin-left: 35px;
    }

    thead {
        background: linear-gradient(45deg, #2193b0, #6dd5ed);
        color: white;
    }

    th {
        padding: 15px;
        text-align: left;
        font-weight: 600;
        font-size: 14px;
        text-transform: uppercase;
    }

    td {
        padding: 12px 15px;
        border-bottom: 1px solid #ddd;
        font-size: 14px;
        vertical-align: middle;
    }

    tr:last-child td {
        border-bottom: none;
    }

    img {
        border-radius: 4px;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        object-fit: cover;
    }

    /* Status styles */
    td:nth-last-child(2) {
        font-weight: 500;
    }

    /* Price column */
    td:nth-child(5) {
        font-weight: 600;
        color: #2193b0;
    }

    /* Responsive design */
    @media (max-width: 768px) {
        table {
            display: block;
            overflow-x: auto;
            white-space: nowrap;
        }

        th, td {
            padding: 12px 10px;
        }

        h2 {
            font-size: 1.5em;
        }
    }

    /* Custom scrollbar for webkit browsers */
    ::-webkit-scrollbar {
        height: 6px;
        width: 6px;
    }

    ::-webkit-scrollbar-track {
        background: #f1f1f1;
    }

    ::-webkit-scrollbar-thumb {
        background: #2193b0;
        border-radius: 3px;
    }

    ::-webkit-scrollbar-thumb:hover {
        background: #6dd5ed;
    }
</style>
</head>
<body>
<%@include file="NavBar.jsp" %>
	<c:if test="${empty userobj}">
		<c:redirect url="login.jsp" />
	</c:if>
    <h2>All Books</h2>
    
    <c:if test="${not empty succMsg}">
		<p>${succMsg}</p>
		<c:remove var="succMsg" scope="session"/>
	</c:if>
	
	<c:if test="${not empty failMsg}">
		<p>${failMsg}</p>
		<c:remove var="failMsg" scope="session"/>
	</c:if>
	
    <table>
        <thead class="bg-primary text-white">
        <tr>
            <th scope="col">ID</th>
            <th scope="col">Image</th>
            <th scope="col">Book Name</th>
            <th scope="col">Author</th>
            <th scope="col">Price</th>
            <th scope="col">Categories</th>
            <th scope="col">Status</th>
            <th scope="col">Action</th>
        </tr>
        </thead>
        
        <%
            BookDAOImpl dao = new BookDAOImpl(DBConnection.getConnection());
            List<BookDtls> list = dao.getAllBooks();
            for(BookDtls b : list) {
                %>
                
                <tr>
                    <td><%=b.getBookId()%></td>
                    <td><img src="images/<%=b.getPhotoName()%>" style="width: 50px; height: 50px" ></td>
                    <td><%=b.getBookName()%></td>
                    <td><%=b.getAuthor()%></td>
                    <td><%=b.getPrice()%></td>
                    <td><%=b.getBookCategory()%></td>
                    <td><%=b.getStatus()%></td>
                    <td><a href="editBooks.jsp?id=<%=b.getBookId()%>">Edit</a>
                    	<a href="DeleteBookServlet?id=<%=b.getBookId()%>">Delete</a></td>
                </tr>
                
                <% 
            }
        %>
    </table>
</body>
</html>