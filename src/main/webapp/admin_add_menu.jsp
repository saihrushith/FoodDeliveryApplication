<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Menu Item - CraveCart Admin</title>
    <link rel="stylesheet" href="css/style.css?v=12">
</head>
<body style="background-color: #f8f9fa;">
    <!-- Simple Header -->
    <header class="navbar" style="box-shadow: 0 2px 8px rgba(0,0,0,0.05);">
        <div class="nav-container">
            <div class="logo">CraveCart Admin</div>
            <div class="auth-links">
                <a href="admin_manage_menu?restaurantId=<%= request.getParameter("restaurantId") %>" style="font-weight: 500; color: #555; text-decoration: none;">&larr; Back to Manage Menu</a>
            </div>
        </div>
    </header>

    <div class="auth-wrapper" style="margin-top: 40px; margin-bottom: 40px;">
        <div class="auth-container" style="max-width: 500px;">
            <div class="auth-header">
                <h2>Add New Menu Item</h2>
                <p>Create a new food item for your restaurant menu</p>
            </div>

            <% if ("true".equals(request.getParameter("success"))) { %>
                <div style="background-color: #d4edda; color: #155724; padding: 10px; border-radius: 6px; margin-bottom: 20px; text-align: center;">
                    Menu item added successfully!
                </div>
            <% } %>
            <% if ("invalid".equals(request.getParameter("error"))) { %>
                <div style="background-color: #f8d7da; color: #721c24; padding: 10px; border-radius: 6px; margin-bottom: 20px; text-align: center;">
                    Invalid input data. Please try again.
                </div>
            <% } %>

            <form action="AdminAddMenuServlet" method="POST" class="auth-form">
                <div class="form-group" style="display: none;">
                    <label>Restaurant ID</label>
                    <input type="number" name="restaurantId" value="<%= request.getParameter("restaurantId") %>" required>
                </div>

                <div class="form-group">
                    <label>Item Name</label>
                    <input type="text" name="itemName" required placeholder="e.g., Chicken Biryani">
                </div>
                
                <div class="form-group">
                    <label>Description</label>
                    <textarea name="description" required placeholder="Delicious spicy biryani..." style="width: 100%; padding: 12px; border: 1px solid #ccc; border-radius: 8px; font-family: inherit; font-size: 15px; resize: vertical; min-height: 80px;"></textarea>
                </div>

                <div class="form-row" style="display: flex; gap: 15px;">
                    <div class="form-group" style="flex: 1;">
                        <label>Price (₹)</label>
                        <input type="number" step="0.01" name="price" required placeholder="e.g., 250">
                    </div>
                    <div class="form-group" style="flex: 1;">
                        <label>Discount (%)</label>
                        <input type="number" name="discount" value="0" placeholder="e.g., 10">
                    </div>
                </div>

                <div class="form-group">
                    <label>Category</label>
                    <input type="text" name="category" placeholder="e.g., Main Course, Dessert">
                </div>
                
                <div class="form-group">
                    <label>Image URL (Online Link)</label>
                    <input type="url" name="imagePath" placeholder="https://...">
                    <small style="color: #888; display: block; margin-top: 5px;">Paste a public image URL of the food.</small>
                </div>
                
                <div class="form-group" style="display: flex; align-items: center; gap: 10px; margin-bottom: 20px;">
                    <input type="checkbox" name="isAvailable" id="isAvailable" checked style="width: auto;">
                    <label for="isAvailable" style="margin: 0; cursor: pointer;">Item is available</label>
                </div>

                <button type="submit" class="auth-btn">Add to Menu</button>
            </form>
        </div>
    </div>
</body>
</html>
