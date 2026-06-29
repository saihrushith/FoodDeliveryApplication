<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.food.model.Menu" %>
<%@ page import="com.food.model.User" %>
<%
    List<Menu> searchResults = (List<Menu>) request.getAttribute("searchResults");
    String keyword = (String) request.getAttribute("keyword");
    Integer cartRestaurantId = (Integer) session.getAttribute("restaurantId");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Results: <%= keyword != null ? keyword : "" %> - CraveCart</title>
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .restaurant-header {
            background-color: var(--brand-color);
            color: #fff;
            padding: 40px 20px;
            text-align: center;
            border-bottom: 5px solid #d65c15;
            margin-top: 70px;
        }
        .restaurant-header h1 {
            font-size: 36px;
            margin-bottom: 10px;
            font-weight: 800;
        }
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
            padding: 40px 20px;
            max-width: 1200px;
            margin: 0 auto;
        }
        .menu-card {
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            transition: transform 0.2s, box-shadow 0.2s;
            display: flex;
            flex-direction: column;
        }
        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 24px rgba(0,0,0,0.1);
        }
        .menu-img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }
        .menu-content {
            padding: 20px;
            display: flex;
            flex-direction: column;
            flex: 1;
        }
        .menu-title {
            font-size: 18px;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 8px;
        }
        .menu-restaurant {
            font-size: 13px;
            color: var(--text-muted);
            margin-bottom: 10px;
            font-weight: 500;
        }
        .menu-desc {
            font-size: 14px;
            color: var(--text-muted);
            line-height: 1.4;
            flex: 1;
        }
        .menu-footer {
            margin-top: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 1px solid var(--border-color);
            padding-top: 15px;
        }
        .menu-price {
            font-size: 18px;
            font-weight: 700;
            color: var(--text-dark);
        }
        .menu-price-original {
            font-size: 14px;
            color: #999;
            text-decoration: line-through;
            margin-left: 8px;
        }
        .add-to-cart-btn {
            padding: 8px 16px;
            background: #fff;
            color: var(--brand-color);
            border: 1px solid var(--brand-color);
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
        }
        .add-to-cart-btn:hover {
            background: var(--brand-color);
            color: #fff;
        }
        .discount-tag {
            position: absolute;
            top: 10px;
            left: 10px;
            background: #256fef;
            color: white;
            padding: 4px 8px;
            font-size: 12px;
            font-weight: bold;
            border-radius: 4px;
        }
    </style>
</head>
<body style="background-color: var(--bg-main);">

    <header class="navbar" style="box-shadow: 0 2px 8px rgba(0,0,0,0.05); background: rgba(255, 255, 255, 0.6); backdrop-filter: blur(20px);">
        <div class="nav-container">
            <a href="home" style="display: flex; align-items: center; text-decoration: none; gap: 10px;">
                <img src="images/logo.png?v=2" alt="Logo" style="height: 40px; width: auto; object-fit: contain;">
                <span style="font-size: 26px; font-weight: 900; font-style: italic; color: #f37021; letter-spacing: -1px;">CraveCart</span>
            </a>
            <div class="auth-links" style="display: flex; gap: 20px; align-items: center;">
                <% User loggedInUser = (User) session.getAttribute("loggedInUser"); %>
                <% if (loggedInUser != null) { %>
                    <span style="font-size: 16px; font-weight: 500; color: #1c1c1c;"><%= loggedInUser.getUsername() %></span>
                <% } else { %>
                    <a href="login.jsp" style="font-size: 15px; color: #1c1c1c; text-decoration: none; font-weight: 500;">Log in</a>
                    <a href="register.jsp" style="font-size: 15px; color: #1c1c1c; text-decoration: none; font-weight: 500;">Sign up</a>
                <% } %>
                <a href="cart.jsp" style="font-weight: 600; color: var(--brand-color); text-decoration: none; margin-left: 10px;">🛒 Cart</a>
            </div>
        </div>
    </header>

    <div class="restaurant-header">
        <h1>Inspiration for your first order: <%= keyword != null ? keyword : "All" %></h1>
        <p>Explore matching dishes across all CraveCart restaurants!</p>
    </div>

    <div class="menu-grid">
        <%
            if (searchResults != null && !searchResults.isEmpty()) {
                for (Menu item : searchResults) {
        %>
            <div class="menu-card" style="position: relative;">
                <% if(item.getDiscount() > 0) { %>
                    <div class="discount-tag"><%= item.getDiscount() %>% OFF</div>
                <% } %>
                <img class="menu-img" src="<%= item.getImagePath() != null && !item.getImagePath().trim().isEmpty() ? item.getImagePath() : "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400&fit=crop" %>" alt="<%= item.getItemName() %>">
                <div class="menu-content">
                    <div class="menu-title"><%= item.getItemName() %></div>
                    <div class="menu-restaurant">From: <strong><%= item.getRestaurantName() != null ? item.getRestaurantName() : "Unknown Restaurant" %></strong></div>
                    <div class="menu-desc"><%= item.getDescription() != null ? item.getDescription() : "" %></div>
                    <div class="menu-footer">
                        <div>
                            <% if(item.getDiscount() > 0) { 
                                double discountedPrice = item.getPrice() - (item.getPrice() * item.getDiscount() / 100.0);
                            %>
                                <span class="menu-price">₹<%= String.format("%.2f", discountedPrice) %></span>
                                <span class="menu-price-original">₹<%= item.getPrice() %></span>
                            <% } else { %>
                                <span class="menu-price">₹<%= item.getPrice() %></span>
                            <% } %>
                        </div>
                        <form action="cart" method="POST" style="margin: 0;"
                            <% if (cartRestaurantId != null && cartRestaurantId != item.getRestaurantId()) { %>
                                onsubmit="return confirm('Your cart contains items from another restaurant. If you add this item, your previous cart will be cleared. Do you want to start afresh?');"
                            <% } %>
                        >
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                            <input type="hidden" name="restaurantId" value="<%= item.getRestaurantId() %>">
                            <input type="hidden" name="name" value="<%= item.getItemName() %>">
                            <% double finalPrice = item.getPrice() - (item.getPrice() * item.getDiscount() / 100.0); %>
                            <input type="hidden" name="price" value="<%= finalPrice %>">
                            <input type="hidden" name="quantity" value="1">
                            <input type="hidden" name="imagePath" value="<%= item.getImagePath() %>">
                            <button type="submit" class="add-to-cart-btn">ADD +</button>
                        </form>
                    </div>
                </div>
            </div>
        <%
                }
            } else {
        %>
            <div style="grid-column: 1 / -1; text-align: center; padding: 50px; color: #888;">
                <div style="font-size: 50px; margin-bottom: 20px;">🍽️</div>
                <h3>Oops! No dishes found for "<%= keyword %>".</h3>
                <p>Try searching for something else or browse our restaurants!</p>
                <br>
                <a href="home" style="color: var(--brand-color); font-weight: 600; text-decoration: none;">Go Back Home</a>
            </div>
        <%
            }
        %>
    </div>

</body>
</html>
