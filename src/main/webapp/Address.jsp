<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Address</title>
    <style>
        /* Reset default styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Arial', sans-serif;
            line-height: 1.6;
            background-color: #f0f4f8;
            color: #333;
        }

        .container {
            max-width: 600px;
            margin: 2rem auto;
            padding: 2rem;
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        h2 {
            font-size: 2rem;
            color: #2c3e50;
            margin-bottom: 1.5rem;
            text-align: center;
        }

        .newDiv1 {
            width: 100%;
        }

        form {
            display: flex;
            flex-direction: column;
        }

        label {
            margin-bottom: 0.5rem;
            font-weight: bold;
            color: #34495e;
        }

        input[type="text"] {
            margin-bottom: 1rem;
            padding: 0.8rem;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 1rem;
            transition: border-color 0.3s ease;
        }

        input[type="text"]:focus {
            outline: none;
            border-color: #3498db;
        }

        input[type="text"]::placeholder {
            color: #999;
        }

        input[type="submit"] {
            background-color: #3498db;
            color: #ffffff;
            border: none;
            padding: 1rem;
            font-size: 1rem;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #2980b9;
        }

        /* Responsive design */
        @media (max-width: 650px) {
            .container {
                margin: 1rem;
                padding: 1rem;
            }

            h2 {
                font-size: 1.5rem;
            }

            input[type="text"], input[type="submit"] {
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body>
    <%@include file="navBarUser.jsp"%>
    
    <div class="container">
        <h2>Add Address</h2>
        
        <div class="newDiv1">
            <form action="" method="post">
                <label for="address1">Address Line 1:</label>
                <input type="text" id="address1" name="address1" placeholder="Enter your address" required>
                
                <label for="address2">Address Line 2:</label>
                <input type="text" id="address2" name="address2" placeholder="Enter additional address info">
                
                <label for="city">City:</label>
                <input type="text" id="city" name="city" placeholder="Enter your city" required>
                
                <label for="country">Country:</label>
                <input type="text" id="country" name="country" placeholder="Enter your country" required>
                
                <label for="zip">ZIP:</label>
                <input type="text" id="zip" name="zip" placeholder="Enter your ZIP code" required>
                
                <input type="submit" value="Save Address" id="submit">
            </form>
        </div>
    </div>
    
    <%@include file="footer.jsp"%>
</body>
</html>