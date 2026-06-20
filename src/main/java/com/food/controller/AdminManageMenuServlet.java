package com.food.controller;

import java.io.IOException;
import java.util.List;

import com.food.dao.MenuDao;
import com.food.dao.RestaurantDao;
import com.food.dao.implementation.MenuDaoImpl;
import com.food.dao.implementation.RestaurantDaoImpl;
import com.food.model.AdminUser;
import com.food.model.Menu;
import com.food.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin_manage_menu")
public class AdminManageMenuServlet extends HttpServlet {
    private MenuDao menuDao;
    private RestaurantDao restaurantDao;

    @Override
    public void init() throws ServletException {
        menuDao = new MenuDaoImpl();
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
        int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));

        Restaurant restaurant = restaurantDao.getRestaurant(restaurantId);
        
        // Security check: ensure this admin owns this restaurant
        if (restaurant.getAdminUserId() != admin.getAdminId()) {
            response.sendRedirect("admin_dashboard");
            return;
        }

        List<Menu> menus = menuDao.getAllMenusByRestaurant(restaurantId);
        
        request.setAttribute("restaurant", restaurant);
        request.setAttribute("menus", menus);
        request.getRequestDispatcher("admin_manage_menu.jsp").forward(request, response);
    }
}
