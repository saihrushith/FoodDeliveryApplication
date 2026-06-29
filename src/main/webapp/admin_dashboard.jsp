<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.food.model.Restaurant" %>
<%@ page import="com.food.model.AdminUser" %>
<%
    AdminUser admin = (AdminUser) session.getAttribute("loggedInAdmin");
    if (admin == null) {
        response.sendRedirect("admin_login.html");
        return;
    }
    List<Restaurant> myRestaurants = (List<Restaurant>) request.getAttribute("myRestaurants");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - CraveCart</title>
    <link rel="stylesheet" href="css/style.css?v=13">
    <style>
        .dashboard-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }
        .dashboard-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid var(--border-color);
        }
        .dashboard-header h1 {
            font-size: 28px;
            color: var(--text-dark);
        }
        .btn-add {
            background-color: var(--brand-color);
            color: white;
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: background-color 0.2s;
        }
        .btn-add:hover {
            background-color: #e06015;
        }
        .restaurant-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 25px;
        }
        .admin-rest-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            border: 1px solid var(--border-color);
            display: flex;
            flex-direction: column;
        }
        .admin-rest-img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }
        .admin-rest-info {
            padding: 20px;
            flex-grow: 1;
        }
        .admin-rest-title {
            font-size: 20px;
            font-weight: 700;
            margin-bottom: 8px;
            color: var(--text-dark);
        }
        .admin-rest-meta {
            color: var(--text-muted);
            font-size: 14px;
            margin-bottom: 20px;
        }
        .admin-rest-actions {
            display: flex;
            gap: 10px;
            padding: 15px 20px;
            background-color: #f8f9fa;
            border-top: 1px solid var(--border-color);
        }
        .btn-action {
            flex: 1;
            text-align: center;
            padding: 10px;
            border-radius: 6px;
            font-weight: 600;
            text-decoration: none;
            font-size: 14px;
            transition: all 0.2s;
        }
        .btn-manage {
            background-color: var(--brand-color);
            color: white;
        }
        .btn-manage:hover {
            background-color: #e06015;
        }
        .btn-edit {
            background-color: #fff;
            color: var(--text-dark);
            border: 1px solid var(--border-color);
        }
        .btn-edit:hover {
            background-color: #f1f1f1;
        }
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 12px;
            border: 1px dashed #ccc;
        }
        .empty-state h3 {
            margin-bottom: 15px;
            color: var(--text-dark);
        }
    </style>
</head>
<body style="background-color: #f8f9fa; margin: 0; font-family: var(--font-family);">

    <header class="navbar" style="box-shadow: 0 2px 8px rgba(0,0,0,0.05); background: white;">
        <div class="nav-container">
            <div class="logo">CraveCart <span>Admin</span></div>
            <div class="auth-links">
                <span style="font-weight: 500; color: #555; margin-right: 15px;">Welcome, <%= admin.getUsername() %></span>
                <a href="home" style="font-weight: 500; color: #555; text-decoration: none; margin-right: 15px;">View Main Site</a>
                <a href="LogoutServlet" style="color: var(--brand-color); font-weight: 600; text-decoration: none;">Logout</a>
            </div>
        </div>
    </header>

    <div class="dashboard-container">
        <div class="dashboard-header">
            <h1>My Restaurants</h1>
            <a href="add_restaurant.html" class="btn-add">+ Add New Restaurant</a>
        </div>

        <% if (myRestaurants == null || myRestaurants.isEmpty()) { %>
            <div class="empty-state">
                <h3>You haven't added any restaurants yet!</h3>
                <p style="color: #666; margin-bottom: 20px;">Get started by listing your first restaurant on CraveCart.</p>
                <a href="add_restaurant.html" class="btn-add">Add Your First Restaurant</a>
            </div>
        <% } else { %>
            <div class="restaurant-grid">
                <% for (Restaurant r : myRestaurants) { %>
                    <div class="admin-rest-card">
                        <img src="<%= r.getImagePath() %>" alt="<%= r.getName() %>" class="admin-rest-img" onerror="this.src='images/default_restaurant.jpg'">
                        <div class="admin-rest-info">
                            <div class="admin-rest-title"><%= r.getName() %></div>
                            <div class="admin-rest-meta">
                                <%= r.getCuisineType() %> • <%= r.getDeliveryTime() %> mins<br>
                                <span style="display: inline-block; margin-top: 5px; color: <%= r.isActive() ? "var(--rating-green)" : "#e03546" %>; font-weight: 600;">
                                    Status: <%= r.isActive() ? "Active" : "Inactive" %>
                                </span>
                            </div>
                        </div>
                        <div class="admin-rest-actions">
                            <a href="admin_orders?restaurantId=<%= r.getRestaurantId() %>" class="btn-action" style="background-color: #28a745; color: white;">View Orders</a>
                            <a href="admin_manage_menu?restaurantId=<%= r.getRestaurantId() %>" class="btn-action btn-manage">Manage Menu</a>
                            <a href="admin_edit_restaurant?restaurantId=<%= r.getRestaurantId() %>" class="btn-action btn-edit">Edit Details</a>
                        </div>
                    </div>
                <% } %>
            </div>
        <% } %>
    </div>

</body>
</html>
