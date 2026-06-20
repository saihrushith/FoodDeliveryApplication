package com.food.controller;

import java.io.IOException;
import java.util.List;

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

@WebServlet("/admin_dashboard")
public class AdminDashboardServlet extends HttpServlet {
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
        List<Restaurant> myRestaurants = restaurantDao.getRestaurantsByAdmin(admin.getAdminId());
        
        request.setAttribute("myRestaurants", myRestaurants);
        request.getRequestDispatcher("admin_dashboard.jsp").forward(request, response);
    }
}
