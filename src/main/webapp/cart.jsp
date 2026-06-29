<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.food.model.User" %>
<%@ page import="com.food.model.Cart" %>
<%@ page import="com.food.model.CartItem" %>
<%@ page import="java.util.Map" %>
<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");
    Cart cart = (Cart) session.getAttribute("cart");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Cart - CraveCart</title>
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/style.css?v=12">
    <style>
        .cart-container {
            max-width: 800px;
            margin: 40px auto;
            padding: 20px;
            background: var(--bg-white);
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            font-family: 'Inter', sans-serif;
        }
        .cart-header {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 20px;
            color: var(--text-dark);
            border-bottom: 1px solid var(--border-color);
            padding-bottom: 10px;
        }
        .cart-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 15px 0;
            border-bottom: 1px solid var(--border-color);
        }
        .item-info {
            flex: 1;
        }
        .item-name {
            font-size: 16px;
            font-weight: 600;
            color: var(--text-dark);
        }
        .item-price {
            font-size: 14px;
            color: var(--text-muted);
            margin-top: 5px;
        }
        .item-controls {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .qty-controls {
            display: flex;
            align-items: center;
            border: 1px solid var(--brand-color);
            border-radius: 6px;
            overflow: hidden;
        }
        .qty-btn {
            background: #fff;
            color: var(--brand-color);
            border: none;
            padding: 5px 12px;
            font-size: 18px;
            cursor: pointer;
            font-weight: bold;
        }
        .qty-btn:hover {
            background: #fdf2f2;
        }
        .qty-display {
            padding: 5px 12px;
            font-size: 14px;
            font-weight: 600;
            color: var(--brand-color);
            background: #fdf2f2;
        }
        .remove-btn {
            color: #888;
            background: none;
            border: none;
            font-size: 14px;
            cursor: pointer;
            text-decoration: underline;
        }
        .remove-btn:hover {
            color: var(--brand-color);
        }
        .cart-summary {
            margin-top: 30px;
            padding-top: 20px;
            border-top: 2px dashed var(--border-color);
            text-align: right;
        }
        .cart-total {
            font-size: 20px;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 20px;
        }
        .cart-actions {
            display: flex;
            justify-content: flex-end;
            gap: 15px;
        }
        .btn-secondary {
            padding: 12px 24px;
            background: #fff;
            color: var(--text-dark);
            border: 1px solid var(--border-color);
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .btn-secondary:hover {
            background: #f8f8f8;
        }
        .btn-primary {
            padding: 12px 24px;
            background: var(--brand-color);
            color: #fff;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .btn-primary:hover {
            background: #d65c15;
        }
        .empty-cart {
            text-align: center;
            padding: 50px 0;
            color: var(--text-muted);
            font-size: 18px;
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
            <% } else { %>
                <a href="login.jsp" style="text-decoration: none; font-weight: 600; color: var(--brand-color);">Login</a>
            <% } %>
        </div>
    </nav>

    <div class="cart-container">
        <div class="cart-header">Your Cart</div>

        <% 
            if (cart == null || cart.getItems().isEmpty()) { 
        %>
            <div class="empty-cart">
                <div style="font-size: 40px; margin-bottom: 10px;">🛒</div>
                Your cart is feeling a bit empty.<br>
                <a href="home" style="color: var(--brand-color); font-weight: 600; text-decoration: none; margin-top: 15px; display: inline-block;">Browse Restaurants</a>
            </div>
        <% 
            } else { 
                int currentRestaurantId = 0;
        %>
            <div>
                <% 
                    for (Map.Entry<Integer, CartItem> entry : cart.getItems().entrySet()) { 
                        CartItem item = entry.getValue();
                        currentRestaurantId = item.getRestaurantId();
                %>
                    <div class="cart-item">
                        <div style="display: flex; align-items: center; flex: 1; gap: 15px;">
                            <img src="<%= item.getImagePath() %>" alt="<%= item.getName() %>" style="width: 60px; height: 60px; object-fit: cover; border-radius: 8px;">
                            <div class="item-info">
                                <div class="item-name"><%= item.getName() %></div>
                                <div class="item-price">₹<%= String.format("%.2f", item.getPrice()) %></div>
                            </div>
                        </div>
                        <div class="item-controls">
                            <div class="qty-controls">
                                <form action="cart" method="POST" style="margin: 0;">
                                    <% if (item.getQuantity() - 1 <= 0) { %>
                                        <input type="hidden" name="action" value="delete">
                                    <% } else { %>
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="quantity" value="<%= item.getQuantity() - 1 %>">
                                    <% } %>
                                    <input type="hidden" name="menuId" value="<%= item.getItemId() %>">
                                    <button type="submit" class="qty-btn">-</button>
                                </form>
                                <span class="qty-display"><%= item.getQuantity() %></span>
                                <form action="cart" method="POST" style="margin: 0;">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="menuId" value="<%= item.getItemId() %>">
                                    <input type="hidden" name="quantity" value="<%= item.getQuantity() + 1 %>">
                                    <button type="submit" class="qty-btn">+</button>
                                </form>
                            </div>
                            <div style="font-weight: 600; width: 80px; text-align: right;">
                                ₹<%= String.format("%.2f", item.getTotalPrice()) %>
                            </div>
                            <form action="cart" method="POST" style="margin: 0;">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="menuId" value="<%= item.getItemId() %>">
                                <button type="submit" class="remove-btn">Remove</button>
                            </form>
                        </div>
                    </div>
                <% } %>
            </div>

            <div class="cart-summary">
                <div class="cart-total">
                    Grand Total: ₹<%= String.format("%.2f", cart.getTotalAmount()) %>
                </div>
                <div class="cart-actions">
                    <a href="MenuServlet?restaurantId=<%= currentRestaurantId %>" class="btn-secondary">Add More Items</a>
                    <a href="checkout.jsp" class="btn-primary">Proceed to Checkout</a>
                </div>
            </div>
        <% } %>
    </div>

</body>
</html>
