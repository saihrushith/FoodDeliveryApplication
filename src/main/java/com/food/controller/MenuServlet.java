package com.food.controller;

import com.food.dao.MenuDao;
import com.food.dao.RestaurantDao;
import com.food.dao.implementation.MenuDaoImpl;
import com.food.dao.implementation.RestaurantDaoImpl;
import com.food.model.Menu;
import com.food.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/MenuServlet")
public class MenuServlet extends HttpServlet {
    private MenuDao menuDao;
    private RestaurantDao restaurantDao;

    @Override
    public void init() throws ServletException {
        menuDao = new MenuDaoImpl();
        restaurantDao = new RestaurantDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String restaurantIdParam = request.getParameter("restaurantId");
        
        if (restaurantIdParam == null || restaurantIdParam.isEmpty()) {
            response.sendRedirect("home");
            return;
        }

        try {
            int restaurantId = Integer.parseInt(restaurantIdParam);
            
            Restaurant restaurant = restaurantDao.getRestaurant(restaurantId);
            List<Menu> menuList = menuDao.getAllMenusByRestaurant(restaurantId);

            if (restaurant == null) {
                response.sendRedirect("home");
                return;
            }

            request.setAttribute("restaurant", restaurant);
            request.setAttribute("menuList", menuList);
            
            request.getRequestDispatcher("menu.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect("home");
        }
    }
}
