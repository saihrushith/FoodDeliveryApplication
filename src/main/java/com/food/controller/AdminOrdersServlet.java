package com.food.controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.food.dao.OrderTableDao;
import com.food.dao.UserDao;
import com.food.dao.implementation.OrderTableDaoImpl;
import com.food.dao.implementation.UserDaoImpl;
import com.food.model.AdminUser;
import com.food.model.OrderTable;
import com.food.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin_orders")
public class AdminOrdersServlet extends HttpServlet {
    private OrderTableDao orderDao;
    private UserDao userDao;

    @Override
    public void init() throws ServletException {
        orderDao = new OrderTableDaoImpl();
        userDao = new UserDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInAdmin") == null) {
            response.sendRedirect("admin_login.html");
            return;
        }

        String restaurantIdParam = request.getParameter("restaurantId");
        if (restaurantIdParam == null) {
            response.sendRedirect("admin_dashboard");
            return;
        }

        int restaurantId = Integer.parseInt(restaurantIdParam);

        List<OrderTable> orders = orderDao.getOrdersByRestaurant(restaurantId);
        Map<Integer, User> orderUsers = new HashMap<>();

        for (OrderTable order : orders) {
            User user = userDao.getUserById(order.getUserId());
            orderUsers.put(order.getOrderId(), user);
        }

        request.setAttribute("orders", orders);
        request.setAttribute("orderUsers", orderUsers);
        request.setAttribute("restaurantId", restaurantId);

        request.getRequestDispatcher("admin_orders.jsp").forward(request, response);
    }
}
