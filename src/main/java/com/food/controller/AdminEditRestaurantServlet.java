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

@WebServlet("/admin_edit_restaurant")
public class AdminEditRestaurantServlet extends HttpServlet {
    private RestaurantDao restaurantDao;

    @Override
    public void init() throws ServletException {
        restaurantDao = new RestaurantDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInAdmin") == null) {
            response.sendRedirect("admin_login.html");
            return;
        }

        AdminUser admin = (AdminUser) session.getAttribute("loggedInAdmin");
        
        try {
            int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
            Restaurant restaurant = restaurantDao.getRestaurant(restaurantId);
            
            // Security check to ensure admin owns this restaurant
            if (restaurant == null || restaurant.getAdminUserId() != admin.getAdminId()) {
                response.sendRedirect("admin_dashboard");
                return;
            }
            
            request.setAttribute("restaurant", restaurant);
            request.getRequestDispatcher("admin_edit_restaurant.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard");
        }
    }
}
