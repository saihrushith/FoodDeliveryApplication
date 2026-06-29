<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.food.model.User" %>
<%@ page import="com.food.model.OrderTable" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<OrderTable> orders = (List<OrderTable>) request.getAttribute("orders");
    SimpleDateFormat sdf = new SimpleDateFormat("MMM dd, yyyy - hh:mm a");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order History - CraveCart</title>
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/style.css">
    <style>
        body {
            background-color: #f8f8f8;
            font-family: 'Inter', sans-serif;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 900px;
            margin: 40px auto;
            padding: 0 20px;
        }
        .page-title {
            font-size: 28px;
            font-weight: 800;
            margin-bottom: 30px;
            color: var(--text-dark);
        }
        .order-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 20px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .order-details {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }
        .order-id {
            font-weight: 700;
            font-size: 18px;
            color: var(--text-dark);
        }
        .order-date {
            color: var(--text-muted);
            font-size: 14px;
        }
        .order-status {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            background-color: #e6f7ea;
            color: #28a745;
            width: fit-content;
            margin-top: 5px;
        }
        .order-total {
            text-align: right;
            display: flex;
            flex-direction: column;
            gap: 5px;
        }
        .total-amount {
            font-size: 22px;
            font-weight: 800;
            color: var(--text-dark);
        }
        .payment-mode {
            font-size: 14px;
            color: var(--text-muted);
        }
        .empty-state {
            text-align: center;
            padding: 50px 20px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }
        .empty-state h3 {
            color: var(--text-dark);
            margin-bottom: 15px;
        }
        .btn-order-now {
            display: inline-block;
            padding: 12px 24px;
            background: var(--brand-color);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 700;
            margin-top: 15px;
            transition: background 0.2s;
        }
        .btn-order-now:hover {
            background: #d65c15;
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar" style="background: white; padding: 15px 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.05); display: flex; justify-content: space-between; align-items: center;">
        <div class="logo">
            <a href="home" style="text-decoration: none;">
                <span style="font-size: 26px; font-weight: 900; font-style: italic; color: #f37021; letter-spacing: -1px;">CraveCart</span>
            </a>
        </div>
        <div style="display: flex; gap: 20px; align-items: center;">
            <a href="home" style="text-decoration: none; color: #333; font-weight: 600;">Home</a>
            <a href="LogoutServlet" style="text-decoration: none; color: #ef4f5f; font-weight: 600;">Log Out</a>
            <span style="font-weight: 600; color: #333; background: #f0f0f0; padding: 8px 15px; border-radius: 20px;"><%= loggedInUser.getUsername() %></span>
        </div>
    </nav>

    <div class="container">
        <h1 class="page-title">My Orders</h1>

        <% if (orders == null || orders.isEmpty()) { %>
            <div class="empty-state">
                <h3>You haven't placed any orders yet.</h3>
                <p style="color: var(--text-muted);">Looks like your order history is as empty as your stomach!</p>
                <a href="home" class="btn-order-now">Explore Restaurants</a>
            </div>
        <% } else { %>
            <% for (OrderTable order : orders) { %>
                <div class="order-card">
                    <div class="order-details">
                        <div class="order-id">Order #<%= order.getOrderId() %></div>
                        <div class="order-date"><%= sdf.format(order.getOrderDate()) %></div>
                        <div class="order-status"><%= order.getStatus() %></div>
                    </div>
                    <div class="order-total">
                        <div class="total-amount">₹<%= String.format("%.2f", order.getTotalAmount()) %></div>
                        <div class="payment-mode"><%= order.getPaymentMethod() %></div>
                    </div>
                </div>
            <% } %>
        <% } %>

    </div>

</body>
</html>
