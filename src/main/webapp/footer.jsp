<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Footer Example</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }
        .footer {
            background: linear-gradient(to right, #2c3e50, #3498db);
            color: #ecf0f1;
            padding: 1rem 1rem; /* Reduced top and bottom padding */
        }
        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
        }
        .footer-section {
            flex: 1;
            min-width: 200px;
            margin-bottom: 0.5rem; /* Reduced margin */
        }
        .footer-section h3 {
            font-size: 1rem; /* Reduced font size */
            margin-bottom: 0.5rem; /* Reduced margin */
            border-bottom: 1px solid #ecf0f1; /* Thinner border */
            padding-bottom: 0.25rem; /* Reduced padding */
        }
        .footer-section ul {
            list-style-type: none;
            padding: 0;
            margin: 0; /* Remove default margin */
        }
        .footer-section ul li {
            margin-bottom: 0.25rem; /* Reduced margin */
        }
        .footer-section ul li a {
            color: #ecf0f1;
            text-decoration: none;
            transition: color 0.3s ease;
            font-size: 0.9rem; /* Slightly smaller font size */
        }
        .footer-section ul li a:hover {
            color: #f39c12;
        }
        .social-icons {
            display: flex;
            gap: 0.5rem; /* Reduced gap */
        }
        .social-icons a {
            color: #ecf0f1;
            font-size: 1.2rem; /* Reduced size */
            text-decoration: none;
            transition: color 0.3s ease;
        }
        .social-icons a:hover {
            color: #f39c12;
        }
        .copyright {
            text-align: center;
            margin-top: 1rem; /* Reduced margin */
            padding-top: 0.5rem; /* Reduced padding */
            border-top: 1px solid #ecf0f1;
            font-size: 0.8rem; /* Smaller font size */
        }
        @media (max-width: 768px) {
            .footer-content {
                flex-direction: column;
            }
            .footer-section {
                margin-bottom: 1rem;
            }
        }
    </style>
</head>
<body>
<br><br><br>
    <footer class="footer">
        <div class="footer-content">
            <div class="footer-section">
                <h3>About Us</h3>
                <p>We are dedicated to providing the best service to our customers. Our mission is to make your online experience seamless and enjoyable.</p>
            </div>
            <div class="footer-section">
                <h3>Quick Links</h3>
                <ul>
                    <li><a href="#">Home</a></li>
                    <li><a href="#">Services</a></li>
                    <li><a href="#">Products</a></li>
                    <li><a href="#">Contact</a></li>
                </ul>
            </div>
            <div class="footer-section">
                <h3>Contact Info</h3>
                <ul>
                    <li>Email: info@example.com</li>
                    <li>Phone: (123) 456-7890</li>
                    <li>Address: 123 Web Street, Internet City</li>
                </ul>
            </div>
            <div class="footer-section">
                <h3>Follow Us</h3>
                <div class="social-icons">
                    <a href="#" title="Facebook">&#xf09a;</a>
                    <a href="#" title="Twitter">&#xf099;</a>
                    <a href="#" title="Instagram">&#xf16d;</a>
                    <a href="#" title="LinkedIn">&#xf0e1;</a>
                </div>
            </div>
        </div>
        <div class="copyright">
            &copy; 2023 Your Company Name. All rights reserved.
        </div>
    </footer>
</body>
</html>

    