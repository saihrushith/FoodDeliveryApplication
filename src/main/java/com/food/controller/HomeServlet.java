package com.food.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.food.dao.RestaurantDao;
import com.food.dao.implementation.RestaurantDaoImpl;
import com.food.model.Restaurant;

@WebServlet({"/home", "/HomeServlet", "/restaurants"})
public class HomeServlet extends HttpServlet {
    private RestaurantDao restaurantDao;

    @Override
    public void init() throws ServletException {
        restaurantDao = new RestaurantDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Restaurant> restaurantList = restaurantDao.getAllRestaurants();
        
        request.setAttribute("restaurantList", restaurantList);
        
        request.getRequestDispatcher("restaurant.jsp").forward(request, response);
    }
}
