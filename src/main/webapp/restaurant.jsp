<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.food.model.Restaurant" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CraveCart - Order Food Online in Bengaluru</title>
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/style.css?v=12">
</head>
<body>

    <!-- Header Navigation -->
    <header class="navbar">
        <div class="nav-container">
            <a href="home" style="display: flex; align-items: center; text-decoration: none; gap: 10px;">
                <img src="images/logo.png?v=2" alt="Logo" style="height: 40px; width: auto; object-fit: contain;">
                <span style="font-size: 26px; font-weight: 900; font-style: italic; color: #f37021; letter-spacing: -1px;">CraveCart</span>
            </a>
            <div class="search-bar-container">
                <div class="location-input">
                    <svg viewBox="0 0 24 24" fill="#ef4f5f"><path d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7zm0 9.5c-1.38 0-2.5-1.12-2.5-2.5s1.12-2.5 2.5-2.5 2.5 1.12 2.5 2.5-1.12 2.5-2.5 2.5z"/></svg>
                    <input type="text" placeholder="Table Space UB City, UB" value="Table Space UB City, UB">
                    <svg viewBox="0 0 24 24"><path d="M7 10l5 5 5-5z"/></svg>
                </div>
                <div class="divider"></div>
                <div class="search-input">
                    <svg viewBox="0 0 24 24"><path d="M15.5 14h-.79l-.28-.27A6.471 6.471 0 0 0 16 9.5 6.5 6.5 0 1 0 9.5 16c1.61 0 3.09-.59 4.23-1.57l.27.28v.79l5 4.99L20.49 19l-4.99-5zm-6 0C7.01 14 5 11.99 5 9.5S7.01 5 9.5 5 14 7.01 14 9.5 11.99 14 9.5 14z"/></svg>
                    <input type="text" placeholder="Search for restaurant, cuisine or a dish">
                </div>
            </div>
<%@ page import="com.food.model.User" %>
            <div class="auth-links" style="display: flex; gap: 20px; align-items: center; text-align: center; white-space: nowrap; flex-shrink: 0; margin-left: 10px;">
                <% User loggedInUser = (User) session.getAttribute("loggedInUser"); %>
                
                <% if (loggedInUser != null) { %>
                    <a href="cart.jsp" style="font-weight: 600; color: #ef4f5f; text-decoration: none; margin-right: 15px; font-size: 16px;">🛒 Cart</a>
                    <!-- Logged In User Profile -->
                    <div class="user-profile-dropdown" style="position: relative; display: inline-block;">
                        <div class="profile-trigger" style="display: flex; align-items: center; gap: 10px; cursor: pointer;" onclick="toggleDropdown()">
                            <% String profileImg = loggedInUser.getProfileImageUrl(); %>
                            <img src="<%= (profileImg != null && !profileImg.trim().isEmpty()) ? profileImg : "https://b.zmtcdn.com/data/user_profile_pictures/default_profile_picture.png?fit=around%7C100%3A100&crop=100%3A100%3B%2A%2C%2A" %>" alt="Profile" style="width: 36px; height: 36px; border-radius: 50%; object-fit: cover; border: 1px solid #eee;">
                            <span style="font-size: 16px; font-weight: 500; color: #1c1c1c;"><%= loggedInUser.getUsername() %></span>
                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="margin-top: 2px;"><polyline points="6 9 12 15 18 9"></polyline></svg>
                        </div>
                        <div class="dropdown-menu" id="userDropdown" style="display: none; position: absolute; top: 100%; right: 0; margin-top: 10px; border-radius: 8px; overflow: hidden; width: 200px; z-index: 100; background: white; box-shadow: 0 4px 12px rgba(0,0,0,0.1); border: 1px solid #eee;">
                            <a href="orderHistory" style="display: block; padding: 12px 20px; color: #1c1c1c; border-bottom: 1px solid #eee; text-decoration: none; transition: background 0.2s;">Orders</a>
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
                    <!-- Not Logged In -->
                    <div class="auth-group">
                        <span style="font-size: 11px; font-weight: 700; color: #888; display: block; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 3px;">Customer</span>
                        <div>
                            <a href="login.jsp" style="font-size: 15px;">Log in</a>
                            <span style="color: #ddd; margin: 0 4px;">|</span>
                            <a href="register.jsp" style="font-size: 15px;">Sign up</a>
                        </div>
                    </div>
                    <div class="divider" style="height: 35px; background-color: #eee;"></div>
                    <div class="auth-group">
                        <span style="font-size: 11px; font-weight: 700; color: #888; display: block; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 3px;">Partner</span>
                        <div>
                            <a href="admin_login.html" style="font-size: 15px; color: var(--brand-color);">Log in</a>
                            <span style="color: #ddd; margin: 0 4px;">|</span>
                            <a href="admin_signup.html" style="font-size: 15px; color: var(--brand-color);">Sign up</a>
                        </div>
                    </div>
                <% } %>
            </div>
        </div>
    </header>

    <div class="breadcrumbs-container">
        <a href="#">Home</a> / <a href="#">India</a> / <span>Bengaluru Restaurants</span>
    </div>

    <!-- Top Tabs -->
    <div class="tabs-container">
        <div class="tab">
            <div class="tab-icon-wrapper">
                <img src="https://b.zmtcdn.com/data/o2_assets/78d25215ff4c1299578ed36eefd5f39d1616149985.png" alt="Dining Out">
            </div>
            <span class="tab-title">Dining Out</span>
        </div>
        <div class="tab active">
            <div class="tab-icon-wrapper">
                <img src="https://b.zmtcdn.com/data/o2_assets/c0bb85d3a6347b2ec070a8db694588261616149578.png?output-format=webp" style="opacity: 0.8;" alt="Delivery">
            </div>
            <span class="tab-title">Delivery</span>
        </div>
        <div class="tab">
            <div class="tab-icon-wrapper">
                <img src="https://b.zmtcdn.com/data/o2_assets/01040767e4943c398e38e3592bb1ba8a1616150142.png" alt="Nightlife">
            </div>
            <span class="tab-title">Nightlife</span>
        </div>
    </div>

    <!-- Main Content Background -->
    <main class="main-section">
        <div class="section-wrapper">
            
            <!-- Filters -->
            <div class="filters-row">
                <button class="filter-btn">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="22 3 2 3 10 12.46 10 19 14 21 14 12.46 22 3"></polygon></svg>
                    Filters
                </button>
                <button class="filter-btn">Pure Veg</button>
                <button class="filter-btn">Cuisines <svg width="14" height="14" viewBox="0 0 24 24"><path d="M7 10l5 5 5-5z"/></svg></button>
            </div>

            <!-- Inspiration Carousel -->
            <h2 class="section-title">Inspiration for your first order</h2>
            <div class="carousel-wrapper">
                <a href="search?keyword=Biryani" style="text-decoration: none; color: inherit;">
                    <div class="carousel-item">
                        <div class="circle-img-wrapper"><img class="circle-img" src="https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=200&fit=crop" style="object-fit: cover;" alt="Biryani"></div>
                        <span class="carousel-title">Biryani</span>
                    </div>
                </a>
                <a href="search?keyword=Chicken" style="text-decoration: none; color: inherit;">
                    <div class="carousel-item">
                        <div class="circle-img-wrapper"><img class="circle-img" src="https://b.zmtcdn.com/data/dish_images/197987b7ebcd1ee08f8c25ea4e77e20f1634731334.png" alt="Chicken"></div>
                        <span class="carousel-title">Chicken</span>
                    </div>
                </a>
                <a href="search?keyword=Pizza" style="text-decoration: none; color: inherit;">
                    <div class="carousel-item">
                        <div class="circle-img-wrapper"><img class="circle-img" src="https://b.zmtcdn.com/data/o2_assets/d0bd7c9405ac87f6aa65e31fe55800941632716575.png" alt="Pizza"></div>
                        <span class="carousel-title">Pizza</span>
                    </div>
                </a>
                <a href="search?keyword=Healthy" style="text-decoration: none; color: inherit;">
                    <div class="carousel-item">
                        <div class="circle-img-wrapper"><img class="circle-img" src="https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=200&fit=crop" style="object-fit: cover;" alt="Healthy"></div>
                        <span class="carousel-title">Healthy</span>
                    </div>
                </a>
                <a href="search?keyword=Veg" style="text-decoration: none; color: inherit;">
                    <div class="carousel-item">
                        <div class="circle-img-wrapper"><img class="circle-img" src="https://b.zmtcdn.com/data/o2_assets/52eb9796bb9bcf0eba64c643349e97211634401116.png" alt="Veg Meal"></div>
                        <span class="carousel-title">Veg Meal</span>
                    </div>
                </a>
                <a href="search?keyword=Thali" style="text-decoration: none; color: inherit;">
                    <div class="carousel-item">
                        <div class="circle-img-wrapper"><img class="circle-img" src="https://b.zmtcdn.com/data/o2_assets/e444ade83eb22360b6ca79e6e777955f1632716661.png" alt="Thali"></div>
                        <span class="carousel-title">Thali</span>
                    </div>
                </a>
            </div>

            <!-- Top Brands Carousel -->
            <h2 class="section-title">Top brands for you</h2>
            <div class="carousel-wrapper" style="margin-bottom: 60px;">
                <a href="MenuServlet?restaurantId=7" style="text-decoration: none; color: inherit; display: block;">
                    <div class="carousel-item">
                        <div class="circle-img-wrapper"><img class="circle-img" style="object-fit: contain; padding: 15px;" src="https://b.zmtcdn.com/data/brand_creatives/logos/2aa77cff41af7cdb4ec59574d238f78e_1575883799.png" alt="La Pino'z Pizza"></div>
                        <span class="carousel-title">La Pino'z Pizza</span>
                        <span class="carousel-subtitle">53 min</span>
                    </div>
                </a>
                <a href="MenuServlet?restaurantId=8" style="text-decoration: none; color: inherit; display: block;">
                    <div class="carousel-item">
                        <div class="circle-img-wrapper"><img class="circle-img" src="https://b.zmtcdn.com/data/brand_creatives/logos/775f928725d1a9dd80422632de22c224_1611376239.png" alt="McDonald's"></div>
                        <span class="carousel-title">McDonald's</span>
                        <span class="carousel-subtitle">44 min</span>
                    </div>
                </a>
                <a href="MenuServlet?restaurantId=9" style="text-decoration: none; color: inherit; display: block;">
                    <div class="carousel-item">
                        <div class="circle-img-wrapper"><img class="circle-img" style="object-fit: contain; padding: 25px;" src="https://b.zmtcdn.com/data/brand_creatives/logos/1a985408ca7ad8fd097f2c47db9c5cb6_1611252598.png?output-format=webp" alt="Domino's"></div>
                        <span class="carousel-title">Domino's Pizza</span>
                        <span class="carousel-subtitle">58 min</span>
                    </div>
                </a>
                <a href="MenuServlet?restaurantId=10" style="text-decoration: none; color: inherit; display: block;">
                    <div class="carousel-item">
                        <div class="circle-img-wrapper"><img class="circle-img" src="https://b.zmtcdn.com/data/brand_creatives/logos/80c09d718acddee05a655eb378bb442f_1617875125.png" alt="KFC"></div>
                        <span class="carousel-title">KFC</span>
                        <span class="carousel-subtitle">58 min</span>
                    </div>
                </a>
                <a href="MenuServlet?restaurantId=11" style="text-decoration: none; color: inherit; display: block;">
                    <div class="carousel-item">
                        <div class="circle-img-wrapper"><img class="circle-img" style="object-fit: cover;" src="https://images.unsplash.com/photo-1514933651103-005eec06c04b?w=200&fit=crop" alt="Empire"></div>
                        <span class="carousel-title" style="text-align: center; font-size: 16px;">Empire Restaurant<br>- Since 1966</span>
                        <span class="carousel-subtitle">52 min</span>
                    </div>
                </a>
            </div>

            <!-- Restaurant Grid -->
            <h2 class="section-title">Food Delivery Restaurants in Bengaluru</h2>
            <div class="restaurant-grid">
<%
    List<Restaurant> restaurantList = (List<Restaurant>) request.getAttribute("restaurantList");
    if (restaurantList != null && !restaurantList.isEmpty()) {
        for (Restaurant r : restaurantList) {
%>
                <div class="restaurant-card" onclick="window.location.href='MenuServlet?restaurantId=<%= r.getRestaurantId() %>'" style="cursor: pointer;">
                    <div class="card-img-container">
                        <% if(r.getRating() > 4.2) { %>
                        <div class="promoted-tag">Top Rated</div>
                        <% } %>
                        <div class="time-badge"><%= r.getDeliveryTime() %> min</div>
                        <img class="card-img" src="<%= r.getImagePath() != null ? r.getImagePath() : "https://images.unsplash.com/photo-1514933651103-005eec06c04b?w=400&fit=crop" %>" alt="<%= r.getName() %>">
                    </div>
                    <div class="card-info">
                        <div class="card-row">
                            <h3 class="rest-name"><%= r.getName() %></h3>
                            <div class="rest-rating"><%= r.getRating() %> <svg viewBox="0 0 24 24"><path d="M12 .587l3.668 7.568 8.332 1.151-6.064 5.828 1.48 8.279-7.416-3.967-7.417 3.967 1.481-8.279-6.064-5.828 8.332-1.151z"/></svg></div>
                        </div>
                        <div class="card-row">
                            <span class="rest-cuisine"><%= r.getCuisineType() %></span>
                            <span class="rest-price"><%= r.getAddress() %></span>
                        </div>
                    </div>
                </div>
<%
        }
    } else {
%>
                <p style="grid-column: span 3; text-align: center; color: #888; font-size: 18px; padding: 40px 0;">
                    No restaurants found. Please execute the INSERT queries in your schema.sql!
                </p>
<%
    }
%>
            </div>
        </div>
    </main>

    <!-- Footer Area -->
    <section class="explore-section">
        <div class="accordion">
            <h2 class="section-title">Explore options near me</h2>
            <div class="accordion-item">
                <span>Popular cuisines near me</span>
                <svg width="20" height="20" viewBox="0 0 24 24"><path d="M7 10l5 5 5-5z"/></svg>
            </div>
            <div class="accordion-item">
                <span>Popular restaurant types near me</span>
                <svg width="20" height="20" viewBox="0 0 24 24"><path d="M7 10l5 5 5-5z"/></svg>
            </div>
            <div class="accordion-item">
                <span>Top restaurant chains</span>
                <svg width="20" height="20" viewBox="0 0 24 24"><path d="M7 10l5 5 5-5z"/></svg>
            </div>
            <div class="accordion-item">
                <span>Cities we deliver to</span>
                <svg width="20" height="20" viewBox="0 0 24 24"><path d="M7 10l5 5 5-5z"/></svg>
            </div>
        </div>
    </section>

    <footer class="footer">
        <div class="footer-content">
            <div class="footer-top">
                <div class="footer-logo">CraveCart</div>
                <div class="footer-dropdowns">
                    <button class="footer-dropdown">
                        <img src="https://upload.wikimedia.org/wikipedia/en/4/41/Flag_of_India.svg" width="20" alt="India"> India <svg width="15" height="15" viewBox="0 0 24 24"><path d="M7 10l5 5 5-5z"/></svg>
                    </button>
                    <button class="footer-dropdown">
                        &#127760; English <svg width="15" height="15" viewBox="0 0 24 24"><path d="M7 10l5 5 5-5z"/></svg>
                    </button>
                </div>
            </div>
            <div class="footer-links">
                <div class="link-col">
                    <h4>ABOUT CRAVECART</h4>
                    <a href="#">Who We Are</a>
                    <a href="#">Blog</a>
                    <a href="#">Work With Us</a>
                    <a href="#">Investor Relations</a>
                    <a href="#">Report Fraud</a>
                    <a href="#">Contact Us</a>
                </div>
                <div class="link-col">
                    <h4>CRAVEVERSE</h4>
                    <a href="#">CraveCart</a>
                    <a href="#">Blinkit</a>
                    <a href="#">Feeding India</a>
                    <a href="#">Hyperpure</a>
                </div>
                <div class="link-col">
                    <h4>FOR RESTAURANTS</h4>
                    <a href="#">Partner With Us</a>
                    <a href="#">Apps For You</a>
                </div>
                <div class="link-col">
                    <h4>LEARN MORE</h4>
                    <a href="#">Privacy</a>
                    <a href="#">Security</a>
                    <a href="home" class="logo" style="display: flex; align-items: center;">
                        <img src="images/logo.png?v=1" alt="CraveCart Logo" style="height: 45px; width: auto; object-fit: contain;">
                    </a>
                </div>
                <div class="link-col">
                    <h4>SOCIAL LINKS</h4>
                    <div class="social-links">
                        <div class="social-icon">in</div>
                        <div class="social-icon">tw</div>
                        <div class="social-icon">yt</div>
                        <div class="social-icon">ig</div>
                    </div>
                    <div class="app-badges">
                        <img src="https://b.zmtcdn.com/data/webuikit/9f0c85a5e33adb783fa0aef667075f9e1556003622.png" alt="App Store">
                        <img src="https://b.zmtcdn.com/data/webuikit/23e930757c3df49840c482a8638bf5c31556001144.png" alt="Play Store">
                    </div>
                </div>
            </div>
        </div>
    </footer>

</body>
</html>
