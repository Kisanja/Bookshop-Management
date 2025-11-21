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

	<h2>Edit Books</h2>
	
	<%
		int id = Integer.parseInt(request.getParameter("id"));
		BookDAOImpl dao = new BookDAOImpl(DBConnection.getConnection());
		BookDtls b = dao.getBookById(id);
	%>
	
	<form action="EditBooksServlet" method="post">
		<input type="hidden" name="id" value="<%=b.getBookId()%>">
		Book name : <input type="text" name="bname" value="<%=b.getBookName()%>"> <br><br>
		Author name : <input type="text" name="author" value="<%=b.getAuthor()%>"><br><br>
		Price : <input type="number" name="price" value="<%=b.getPrice()%>"><br><br>
		Book Status : 
		<select id="inputState" name="status">
			<%
				if("Active".equals(b.getStatus())) {
			%>
				<option value="Active">Active</option>
			<%
				} else {
			%>	
				<option value="Inactive">Inactive</option>
			<%
				}
			%>		
		</select> <br><br>
		
		
		
		<input type="submit" value="Update">
		
	</form>
	
	<%@include file="footer.jsp" %>
</body>
</html>