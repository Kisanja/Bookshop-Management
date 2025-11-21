<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Profile</title>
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
    background-color: #f4f4f4;
    color: #333;
}

.profile-container {
    max-width: 800px;
    margin: 2rem auto;
    padding: 2rem;
    background-color: #ffffff;
    border-radius: 8px;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

.profile-title {
    font-size: 2.5rem;
    color: #2c3e50;
    margin-bottom: 1.5rem;
    text-align: center;
}

.profile-actions {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 1rem;
}

.profile-button {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 1.5rem;
    background-color: #3498db;
    color: #ffffff;
    text-decoration: none;
    border-radius: 8px;
    transition: all 0.3s ease;
}

.profile-button:hover {
    background-color: #2980b9;
    transform: translateY(-3px);
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
}

.button-icon {
    font-size: 2rem;
    margin-bottom: 0.5rem;
}

/* Responsive design */
@media (max-width: 600px) {
    .profile-container {
        padding: 1rem;
    }

    .profile-title {
        font-size: 2rem;
    }

    .profile-actions {
        grid-template-columns: 1fr;
    }
}

    	
    </style>
</head>
<body>
    <%@include file="navBarUser.jsp"%>
    <main class="profile-container">
        <h1 class="profile-title">Hello, User</h1>
        <div class="profile-actions">
            <a href="editProfile.jsp" class="profile-button">
                <span class="button-icon">✏️</span>
                Edit Profile
            </a>
            <a href="MyOrder.jsp" class="profile-button">
                <span class="button-icon">📦</span>
                My Orders
            </a>
            <a href="#" class="profile-button">
                <span class="button-icon">❓</span>
                KP Help Center
            </a>
        </div>
    </main>
    <%@include file="footer.jsp"%>
</body>
</html>

