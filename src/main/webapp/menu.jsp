<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.food.model.Menu" %>
<%@ page import="com.food.model.Restaurant" %>
<%
    Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
    List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");
    Integer cartRestaurantId = (Integer) session.getAttribute("restaurantId");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menu - <%= restaurant != null ? restaurant.getName() : "CraveCart" %></title>
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/style.css?v=11">
    <style>
        .restaurant-header {
            background-color: #1a1a1a;
            color: white;
            padding: 40px 20px;
            text-align: center;
        }
        .restaurant-header h1 {
            font-size: 36px;
            margin-bottom: 10px;
        }
        .restaurant-header p {
            color: #ccc;
            font-size: 16px;
        }
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 25px;
            padding: 40px 20px;
            max-width: 1200px;
            margin: 0 auto;
        }
        .menu-card {
            border: 1px solid #eee;
            border-radius: 12px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            transition: box-shadow 0.2s;
            background: white;
        }
        .menu-card:hover {
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .menu-img {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }
        .menu-content {
            padding: 15px;
            flex: 1;
            display: flex;
            flex-direction: column;
        }
        .menu-title {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 5px;
            color: #1c1c1c;
        }
        .menu-desc {
            font-size: 14px;
            color: #666;
            margin-bottom: 15px;
            flex: 1;
        }
        .menu-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: auto;
        }
        .menu-price {
            font-size: 18px;
            font-weight: 500;
            color: #1c1c1c;
        }
        .menu-price-original {
            font-size: 14px;
            color: #888;
            text-decoration: line-through;
            margin-left: 8px;
        }
        .add-to-cart-btn {
            background-color: #ef4f5f;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
        }
        .add-to-cart-btn:hover {
            background-color: #e03546;
        }
        .discount-tag {
            position: absolute;
            background-color: #256fef;
            color: white;
            padding: 4px 8px;
            font-size: 12px;
            font-weight: 600;
            border-radius: 4px;
            margin: 10px;
        }
    </style>
</head>
<body style="background-color: #f8f9fa;">
    <!-- Header Navigation -->
    <header class="navbar" style="box-shadow: 0 2px 8px rgba(0,0,0,0.05); background: rgba(255, 255, 255, 0.6); backdrop-filter: blur(20px);">
<%@ page import="com.food.model.User" %>
        <div class="nav-container">
            <a href="home" style="display: flex; align-items: center; text-decoration: none; gap: 10px;">
                <img src="images/logo.png?v=2" alt="Logo" style="height: 40px; width: auto; object-fit: contain;">
                <span style="font-size: 26px; font-weight: 900; font-style: italic; color: #f37021; letter-spacing: -1px;">CraveCart</span>
            </a>
            <div class="auth-links" style="display: flex; gap: 20px; align-items: center;">
                <% User loggedInUser = (User) session.getAttribute("loggedInUser"); %>
                <% if (loggedInUser != null) { %>
                    <div class="user-profile-dropdown" style="position: relative; display: inline-block;">
                        <div class="profile-trigger" style="display: flex; align-items: center; gap: 10px; cursor: pointer;" onclick="toggleDropdown()">
                            <img src="<%= loggedInUser.getProfileImageUrl() != null ? loggedInUser.getProfileImageUrl() : "https://b.zmtcdn.com/data/user_profile_pictures/default_profile_picture.png?fit=around%7C100%3A100&crop=100%3A100%3B%2A%2C%2A" %>" alt="Profile" style="width: 36px; height: 36px; border-radius: 50%; object-fit: cover; border: 1px solid #eee;">
                            <span style="font-size: 16px; font-weight: 500; color: #1c1c1c;"><%= loggedInUser.getUsername() %></span>
                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="margin-top: 2px;"><polyline points="6 9 12 15 18 9"></polyline></svg>
                        </div>
                        <div class="dropdown-menu" id="userDropdown" style="display: none; position: absolute; top: 100%; right: 0; margin-top: 10px; border-radius: 8px; overflow: hidden; width: 200px; z-index: 100; background: white; box-shadow: 0 4px 12px rgba(0,0,0,0.1); border: 1px solid #eee;">
                            <a href="#" onclick="openEditProfileModal()" style="display: block; padding: 12px 20px; color: #1c1c1c; border-bottom: 1px solid #eee; text-decoration: none; transition: background 0.2s;">✎ Edit Profile</a>
                            <a href="LogoutServlet" style="display: block; padding: 12px 20px; color: #ef4f5f; text-decoration: none; transition: background 0.2s;">Log out</a>
                        </div>
                    </div>

                    <!-- Edit Profile Modal -->
                    <div id="editProfileModal" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.4); z-index: 2000; justify-content: center; align-items: center;">
                        <div style="width: 400px; padding: 30px; text-align: center; background: white; border-radius: 15px; box-shadow: 0 4px 20px rgba(0,0,0,0.1);">
                            <h3 style="margin-bottom: 20px; color: #1c1c1c;">Edit Profile Picture</h3>
                            <form action="EditProfileServlet" method="POST">
                                <input type="url" name="profileImageUrl" placeholder="Paste new Image URL here..." required 
                                       style="width: 100%; padding: 12px; margin-bottom: 20px; border-radius: 8px; border: 1px solid #ccc; background: white; color: #1c1c1c; outline: none;">
                                <div style="display: flex; gap: 10px; justify-content: center;">
                                    <button type="button" onclick="closeEditProfileModal()" style="padding: 10px 20px; border-radius: 8px; border: 1px solid #ddd; background: white; color: #1c1c1c; cursor: pointer;">Cancel</button>
                                    <button type="submit" style="padding: 10px 20px; border-radius: 8px; border: none; background: #f37021; color: white; cursor: pointer;">Save</button>
                                </div>
                            </form>
                        </div>
                    </div>

                    <style>
                        @keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
                        .dropdown-menu a:hover { background: rgba(0,0,0,0.05); }
                    </style>

                    <script>
                        function toggleDropdown() {
                            const dropdown = document.getElementById('userDropdown');
                            dropdown.style.display = dropdown.style.display === 'none' ? 'block' : 'none';
                        }
                        function openEditProfileModal() {
                            document.getElementById('editProfileModal').style.display = 'flex';
                            document.getElementById('userDropdown').style.display = 'none';
                        }
                        function closeEditProfileModal() {
                            document.getElementById('editProfileModal').style.display = 'none';
                        }
                        window.onclick = function(event) {
                            if (!event.target.closest('.user-profile-dropdown') && !event.target.closest('#editProfileModal')) {
                                const dropdown = document.getElementById('userDropdown');
                                if (dropdown && dropdown.style.display === 'block') {
                                    dropdown.style.display = 'none';
                                }
                            }
                        }
                    </script>
                <% } else { %>
                    <a href="login.jsp" style="font-size: 15px; color: #1c1c1c; text-decoration: none; font-weight: 500;">Log in</a>
                    <a href="register.jsp" style="font-size: 15px; color: #1c1c1c; text-decoration: none; font-weight: 500;">Sign up</a>
                <% } %>
                <a href="cart.jsp" style="font-weight: 600; color: #ef4f5f; text-decoration: none; margin-left: 10px;">🛒 Cart</a>
            </div>
        </div>
    </header>

<%
    if (restaurant != null) {
%>
    <div class="restaurant-header">
        <h1><%= restaurant.getName() %></h1>
        <p><%= restaurant.getCuisineType() %> &bull; <%= restaurant.getAddress() %></p>
        <p style="margin-top: 10px; font-weight: bold; color: #fff;">⭐ <%= restaurant.getRating() %></p>
    </div>

    <div class="menu-grid">
        <%
            if (menuList != null && !menuList.isEmpty()) {
                for (Menu item : menuList) {
        %>
            <div class="menu-card" style="position: relative;">
                <% if(item.getDiscount() > 0) { %>
                    <div class="discount-tag"><%= item.getDiscount() %>% OFF</div>
                <% } %>
                <img class="menu-img" src="<%= item.getImagePath() != null && !item.getImagePath().trim().isEmpty() ? item.getImagePath() : "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400&fit=crop" %>" alt="<%= item.getItemName() %>">
                <div class="menu-content">
                    <div class="menu-title"><%= item.getItemName() %></div>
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
                            <% if (cartRestaurantId != null && cartRestaurantId != restaurant.getRestaurantId()) { %>
                                onsubmit="return confirm('Your cart contains items from another restaurant. If you add this item, your previous cart will be cleared. Do you want to start afresh?');"
                            <% } %>
                        >
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                            <input type="hidden" name="restaurantId" value="<%= restaurant.getRestaurantId() %>">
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
                <h3>No items found in the menu.</h3>
                <p>The admin needs to add some delicious food items first!</p>
            </div>
        <%
            }
        %>
    </div>
<%
    } else {
%>
    <div style="text-align: center; padding: 100px;">
        <h2>Restaurant not found.</h2>
        <a href="home" style="color: #ef4f5f; text-decoration: none; font-weight: bold;">Go back to Home</a>
    </div>
<%
    }
%>

</body>
</html>
