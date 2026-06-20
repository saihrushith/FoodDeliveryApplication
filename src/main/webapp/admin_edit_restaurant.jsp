<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.food.model.AdminUser" %>
<%@ page import="com.food.model.Restaurant" %>
<%
    AdminUser admin = (AdminUser) session.getAttribute("loggedInAdmin");
    if (admin == null) {
        response.sendRedirect("admin_login.html");
        return;
    }
    Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
    if (restaurant == null) {
        response.sendRedirect("admin_dashboard");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CraveCart Admin - Edit Restaurant</title>
    <link rel="stylesheet" href="css/style.css?v=13">
</head>
<body class="admin-body">

    <!-- Simple Admin Header -->
    <header class="navbar admin-navbar">
        <div class="nav-container">
            <div class="logo">CraveCart <span>Admin</span></div>
            <div class="auth-links">
                <a href="admin_dashboard" style="font-weight: 500; color: #555; text-decoration: none; margin-right: 15px;">&larr; Back to Dashboard</a>
                <a href="LogoutServlet" style="color: var(--brand-color); font-weight: 600; text-decoration: none;">Logout</a>
            </div>
        </div>
    </header>

    <main class="admin-main">
        <div class="form-card">
            <div class="form-header">
                <h2>Edit Details: <%= restaurant.getName() %></h2>
                <p>Update the restaurant information below.</p>
            </div>
            
            <form action="AdminUpdateRestaurantServlet" method="POST" class="admin-form">
                <input type="hidden" name="restaurantId" value="<%= restaurant.getRestaurantId() %>">
                
                <div class="form-row">
                    <!-- Restaurant Name -->
                    <div class="input-group">
                        <input type="text" id="name" name="name" required placeholder=" " value="<%= restaurant.getName() %>">
                        <label for="name">Restaurant Name</label>
                        <div class="input-highlight"></div>
                    </div>

                    <!-- Cuisine Type -->
                    <div class="input-group">
                        <input type="text" id="cuisine" name="cuisineType" required placeholder=" " value="<%= restaurant.getCuisineType() %>">
                        <label for="cuisine">Cuisine Type (e.g., North Indian, Pizza)</label>
                        <div class="input-highlight"></div>
                    </div>
                </div>

                <div class="form-row">
                    <!-- Delivery Time -->
                    <div class="input-group">
                        <input type="number" id="time" name="deliveryTime" required placeholder=" " min="1" max="180" value="<%= restaurant.getDeliveryTime() %>">
                        <label for="time">Delivery Time (in minutes)</label>
                        <div class="input-highlight"></div>
                    </div>

                    <!-- Rating -->
                    <div class="input-group">
                        <input type="number" id="rating" name="rating" required placeholder=" " min="1.0" max="5.0" step="0.1" value="<%= restaurant.getRating() %>">
                        <label for="rating">Rating (1.0 to 5.0)</label>
                        <div class="input-highlight"></div>
                    </div>
                </div>

                <!-- Address -->
                <div class="input-group">
                    <textarea id="address" name="address" required placeholder=" " rows="3"><%= restaurant.getAddress() %></textarea>
                    <label for="address">Restaurant Address</label>
                    <div class="input-highlight"></div>
                </div>

                <!-- Image URL -->
                <div class="input-group">
                    <input type="url" id="image" name="imagePath" required placeholder=" " value="<%= restaurant.getImagePath() %>">
                    <label for="image">Image URL</label>
                    <div class="input-highlight"></div>
                </div>

                <div class="form-row align-center">
                    <!-- Is Active Toggle -->
                    <div class="toggle-group" style="width: 100%;">
                        <span class="toggle-label">Is Active</span>
                        <label class="switch">
                            <input type="checkbox" name="isActive" value="true" <%= restaurant.isActive() ? "checked" : "" %>>
                            <span class="slider round"></span>
                        </label>
                    </div>
                </div>

                <!-- Submit Button -->
                <button type="submit" class="btn-submit">
                    <span>Update Restaurant</span>
                    <svg viewBox="0 0 24 24" fill="currentColor"><path d="M2.01 21L23 12 2.01 3 2 10l15 2-15 2z"/></svg>
                </button>
            </form>
        </div>
    </main>

</body>
</html>
