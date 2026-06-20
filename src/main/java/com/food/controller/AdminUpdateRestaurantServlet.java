package com.food.controller;

import java.io.IOException;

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

@WebServlet("/AdminUpdateRestaurantServlet")
public class AdminUpdateRestaurantServlet extends HttpServlet {
    private RestaurantDao restaurantDao;

    @Override
    public void init() throws ServletException {
        restaurantDao = new RestaurantDaoImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInAdmin") == null) {
            response.sendRedirect("admin_login.html");
            return;
        }

        AdminUser admin = (AdminUser) session.getAttribute("loggedInAdmin");

        try {
            int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
            String name = request.getParameter("name");
            String cuisineType = request.getParameter("cuisineType");
            int deliveryTime = Integer.parseInt(request.getParameter("deliveryTime"));
            double rating = Double.parseDouble(request.getParameter("rating"));
            String address = request.getParameter("address");
            String imagePath = request.getParameter("imagePath");
            boolean isActive = request.getParameter("isActive") != null;

            // Security check
            Restaurant existingRestaurant = restaurantDao.getRestaurant(restaurantId);
            if (existingRestaurant == null || existingRestaurant.getAdminUserId() != admin.getAdminId()) {
                response.sendRedirect("admin_dashboard");
                return;
            }

            Restaurant restaurant = new Restaurant();
            restaurant.setRestaurantId(restaurantId);
            restaurant.setName(name);
            restaurant.setCuisineType(cuisineType);
            restaurant.setDeliveryTime(deliveryTime);
            restaurant.setRating(rating);
            restaurant.setAddress(address);
            restaurant.setImagePath(imagePath);
            restaurant.setActive(isActive);
            restaurant.setAdminUserId(admin.getAdminId());

            restaurantDao.updateRestaurant(restaurant);

            response.sendRedirect("admin_dashboard?success=true");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard?error=invalid_update");
        }
    }
}
