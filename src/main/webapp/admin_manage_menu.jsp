<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.food.model.Restaurant" %>
<%@ page import="com.food.model.Menu" %>
<%@ page import="com.food.model.AdminUser" %>
<%
    AdminUser admin = (AdminUser) session.getAttribute("loggedInAdmin");
    if (admin == null) {
        response.sendRedirect("admin_login.html");
        return;
    }
    Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
    List<Menu> menus = (List<Menu>) request.getAttribute("menus");
    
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
    <title>Manage Menu - <%= restaurant.getName() %></title>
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
            margin: 0;
        }
        .dashboard-header p {
            color: var(--text-muted);
            margin: 5px 0 0 0;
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
        .menu-table-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            border: 1px solid var(--border-color);
            overflow: hidden;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 15px 20px;
            text-align: left;
            border-bottom: 1px solid var(--border-color);
        }
        th {
            background-color: #f8f9fa;
            font-weight: 600;
            color: var(--text-dark);
        }
        td {
            color: #444;
            vertical-align: middle;
        }
        .menu-img {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 8px;
        }
        .inline-input {
            width: 80px;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-family: inherit;
        }
        .inline-btn {
            background-color: #f1f1f1;
            color: #333;
            border: 1px solid #ccc;
            padding: 8px 12px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.2s;
        }
        .inline-btn:hover {
            background-color: var(--brand-color);
            color: white;
            border-color: var(--brand-color);
        }
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 12px;
            border: 1px dashed #ccc;
        }
        .status-badge {
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
        }
        .status-active {
            background-color: #d4edda;
            color: #155724;
        }
        .status-inactive {
            background-color: #f8d7da;
            color: #721c24;
        }
    </style>
</head>
<body style="background-color: #f8f9fa; margin: 0; font-family: var(--font-family);">

    <header class="navbar" style="box-shadow: 0 2px 8px rgba(0,0,0,0.05); background: white;">
        <div class="nav-container">
            <div class="logo">CraveCart <span>Admin</span></div>
            <div class="auth-links">
                <a href="admin_dashboard" style="font-weight: 500; color: #555; text-decoration: none; margin-right: 15px;">&larr; Back to Dashboard</a>
                <a href="LogoutServlet" style="color: var(--brand-color); font-weight: 600; text-decoration: none;">Logout</a>
            </div>
        </div>
    </header>

    <div class="dashboard-container">
        <div class="dashboard-header">
            <div>
                <h1>Manage Menu</h1>
                <p><%= restaurant.getName() %> - <%= restaurant.getAddress() %></p>
            </div>
            <a href="admin_add_menu.jsp?restaurantId=<%= restaurant.getRestaurantId() %>" class="btn-add">+ Add Menu Item</a>
        </div>

        <% if ("true".equals(request.getParameter("success"))) { %>
            <div style="background-color: #d4edda; color: #155724; padding: 15px; border-radius: 8px; margin-bottom: 20px;">
                Menu updated successfully!
            </div>
        <% } %>

        <% if (menus == null || menus.isEmpty()) { %>
            <div class="empty-state">
                <h3 style="margin-bottom: 15px;">No menu items found.</h3>
                <a href="admin_add_menu.jsp?restaurantId=<%= restaurant.getRestaurantId() %>" class="btn-add">Add First Item</a>
            </div>
        <% } else { %>
            <div class="menu-table-container">
                <table>
                    <thead>
                        <tr>
                            <th>Image</th>
                            <th>Item Details</th>
                            <th>Price (₹)</th>
                            <th>Discount (%)</th>
                            <th>Available</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Menu m : menus) { %>
                            <tr>
                                <td>
                                    <img src="<%= m.getImagePath() %>" alt="Food" class="menu-img" onerror="this.src='images/default_food.jpg'">
                                </td>
                                <td>
                                    <div style="font-weight: 600; font-size: 16px; color: var(--text-dark);"><%= m.getItemName() %></div>
                                    <div style="font-size: 13px; color: #777; margin-top: 4px;"><%= m.getCategory() %></div>
                                </td>
                                <form action="AdminUpdateMenuServlet" method="POST">
                                    <input type="hidden" name="menuId" value="<%= m.getMenuId() %>">
                                    <input type="hidden" name="restaurantId" value="<%= m.getRestaurantId() %>">
                                    <td>
                                        <input type="number" name="price" value="<%= m.getPrice() %>" class="inline-input" step="0.01" required>
                                    </td>
                                    <td>
                                        <input type="number" name="discount" value="<%= m.getDiscount() %>" class="inline-input" required>
                                    </td>
                                    <td>
                                        <label class="switch" style="transform: scale(0.8); margin: 0;">
                                            <input type="checkbox" name="isAvailable" value="true" <%= m.isAvailable() ? "checked" : "" %>>
                                            <span class="slider round"></span>
                                        </label>
                                    </td>
                                    <td>
                                        <button type="submit" class="inline-btn">Update</button>
                                    </td>
                                </form>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } %>
    </div>

</body>
</html>
