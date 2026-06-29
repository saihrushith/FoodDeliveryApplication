<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.food.model.User" %>
<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");
    String orderId = request.getParameter("orderId");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Placed - CraveCart</title>
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .confirmation-container {
            max-width: 600px;
            margin: 80px auto;
            text-align: center;
            background: white;
            padding: 50px 30px;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            font-family: 'Inter', sans-serif;
        }
        .success-icon {
            font-size: 80px;
            color: #28a745;
            margin-bottom: 20px;
        }
        .title {
            font-size: 28px;
            font-weight: 800;
            color: var(--text-dark);
            margin-bottom: 10px;
        }
        .subtitle {
            font-size: 16px;
            color: var(--text-muted);
            margin-bottom: 30px;
            line-height: 1.5;
        }
        .order-id {
            background: #f8f8f8;
            padding: 15px;
            border-radius: 8px;
            font-size: 18px;
            font-weight: 700;
            color: var(--brand-color);
            display: inline-block;
            margin-bottom: 30px;
            letter-spacing: 1px;
        }
        .btn-home {
            display: inline-block;
            padding: 12px 30px;
            background: var(--brand-color);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 600;
            transition: background 0.2s;
        }
        .btn-home:hover {
            background: #d65c15;
        }
    </style>
</head>
<body style="background-color: #f8f8f8;">

    <!-- Navbar Minimal -->
    <nav class="navbar" style="background: white; padding: 15px 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.05); display: flex; justify-content: space-between; align-items: center;">
        <div class="logo">
            <a href="home" style="text-decoration: none;">
                <span style="font-size: 26px; font-weight: 900; font-style: italic; color: #f37021; letter-spacing: -1px;">CraveCart</span>
            </a>
        </div>
        <div>
            <% if (loggedInUser != null) { %>
                <span style="font-weight: 600; color: #333;"><%= loggedInUser.getUsername() %></span>
            <% } %>
        </div>
    </nav>

    <div class="confirmation-container">
        <div class="success-icon">✅</div>
        <div class="title">Order Placed Successfully!</div>
        <div class="subtitle">
            Your delicious food is being prepared and will be delivered soon.<br>
            Thank you for ordering with CraveCart!
        </div>
        
        <% if (orderId != null) { %>
            <div class="order-id">Order ID: #<%= orderId %></div>
        <% } %>
        
        <br>
        <a href="home" class="btn-home">Back to Home</a>
    </div>

</body>
</html>
