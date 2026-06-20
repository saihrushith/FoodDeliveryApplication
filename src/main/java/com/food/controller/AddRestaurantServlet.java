package com.food.controller;

import com.food.dao.RestaurantDao;
import com.food.dao.implementation.RestaurantDaoImpl;
import com.food.model.AdminUser;
import com.food.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/AddRestaurantServlet")
public class AddRestaurantServlet extends HttpServlet {
    private RestaurantDao restaurantDao;

    @Override
    public void init() throws ServletException {
        restaurantDao = new RestaurantDaoImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInAdmin") == null) {
            response.sendRedirect("admin_login.html?error=unauthorized");
            return;
        }

        AdminUser admin = (AdminUser) session.getAttribute("loggedInAdmin");

        try {
            String name = request.getParameter("name");
            String cuisineType = request.getParameter("cuisineType");
            int deliveryTime = Integer.parseInt(request.getParameter("deliveryTime"));
            double rating = Double.parseDouble(request.getParameter("rating"));
            String address = request.getParameter("address");
            String imagePath = request.getParameter("imagePath");
            boolean isActive = request.getParameter("isActive") != null;

            Restaurant restaurant = new Restaurant();
            restaurant.setName(name);
            restaurant.setCuisineType(cuisineType);
            restaurant.setDeliveryTime(deliveryTime);
            restaurant.setRating(rating);
            restaurant.setAddress(address);
            restaurant.setImagePath(imagePath);
            restaurant.setActive(isActive);
            // Ignore the form's adminUserId and use the logged-in user's ID
            restaurant.setAdminUserId(admin.getAdminId());

            restaurantDao.addRestaurant(restaurant);

            response.sendRedirect("admin_dashboard?success=true");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("add_restaurant.html?error=invalid");
        }
    }
}
