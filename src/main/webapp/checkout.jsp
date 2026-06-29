<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.food.model.User" %>
<%@ page import="com.food.model.Cart" %>
<%@ page import="com.food.model.CartItem" %>
<%@ page import="java.util.Map" %>
<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");
    Cart cart = (Cart) session.getAttribute("cart");

    if (loggedInUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    if (cart == null || cart.getItems().isEmpty()) {
        response.sendRedirect("home");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - CraveCart</title>
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .checkout-container {
            max-width: 900px;
            margin: 40px auto;
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 30px;
            font-family: 'Inter', sans-serif;
        }
        .checkout-section {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }
        .section-title {
            font-size: 20px;
            font-weight: 700;
            margin-bottom: 20px;
            color: var(--text-dark);
            border-bottom: 1px solid var(--border-color);
            padding-bottom: 10px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: var(--text-dark);
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid var(--border-color);
            border-radius: 8px;
            font-family: inherit;
            box-sizing: border-box;
        }
        .form-group textarea {
            resize: vertical;
            min-height: 80px;
        }
        .order-summary-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
            font-size: 14px;
        }
        .summary-total {
            border-top: 2px dashed var(--border-color);
            padding-top: 15px;
            margin-top: 15px;
            display: flex;
            justify-content: space-between;
            font-weight: 700;
            font-size: 18px;
        }
        .btn-place-order {
            width: 100%;
            padding: 15px;
            background: var(--brand-color);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 20px;
            transition: background 0.2s;
        }
        .btn-place-order:hover {
            background: #d65c15;
        }
        @media (max-width: 768px) {
            .checkout-container {
                grid-template-columns: 1fr;
            }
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
            <span style="font-weight: 600; color: #333;"><%= loggedInUser.getUsername() %></span>
        </div>
    </nav>

    <div class="checkout-container">
        
        <!-- Left Column: Forms -->
        <div class="checkout-section">
            <form action="CheckoutServlet" method="POST">
                
                <div class="section-title">Delivery Details</div>
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="fullName" value="<%= loggedInUser.getUsername() %>" required>
                </div>
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" value="<%= loggedInUser.getEmail() %>" required>
                </div>
                <div class="form-group">
                    <label>Delivery Address</label>
                    <textarea name="address" required placeholder="Enter your full delivery address..."><%= loggedInUser.getAddress() != null ? loggedInUser.getAddress() : "" %></textarea>
                </div>

                <div class="section-title" style="margin-top: 40px;">Payment Method</div>
                <div class="form-group">
                    <select name="paymentMethod" required>
                        <option value="CashOnDelivery">Cash on Delivery (COD)</option>
                        <option value="CreditCard">Credit Card</option>
                        <option value="UPI">UPI / Net Banking</option>
                    </select>
                </div>

                <button type="submit" class="btn-place-order">Place Order</button>

            </form>
        </div>

        <!-- Right Column: Order Summary -->
        <div class="checkout-section" style="height: fit-content;">
            <div class="section-title">Order Summary</div>
            
            <% for (Map.Entry<Integer, CartItem> entry : cart.getItems().entrySet()) { 
                CartItem item = entry.getValue();
            %>
                <div class="order-summary-item">
                    <span><%= item.getQuantity() %> x <%= item.getName() %></span>
                    <span>₹<%= String.format("%.2f", item.getTotalPrice()) %></span>
                </div>
            <% } %>

            <div class="summary-total">
                <span>To Pay</span>
                <span>₹<%= String.format("%.2f", cart.getTotalAmount()) %></span>
            </div>
            
            <div style="margin-top: 20px; font-size: 12px; color: var(--text-muted); text-align: center;">
                By placing this order, you agree to CraveCart's Terms and Conditions.
            </div>
        </div>

    </div>

</body>
</html>
