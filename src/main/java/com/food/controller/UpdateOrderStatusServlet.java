package com.food.controller;

import java.io.IOException;

import com.food.dao.OrderTableDao;
import com.food.dao.implementation.OrderTableDaoImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/update_order_status")
public class UpdateOrderStatusServlet extends HttpServlet {
    private OrderTableDao orderDao;

    @Override
    public void init() throws ServletException {
        orderDao = new OrderTableDaoImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInAdmin") == null) {
            response.sendRedirect("admin_login.html");
            return;
        }

        String orderIdParam = request.getParameter("orderId");
        String status = request.getParameter("status");
        String restaurantIdParam = request.getParameter("restaurantId");

        if (orderIdParam != null && status != null && restaurantIdParam != null) {
            int orderId = Integer.parseInt(orderIdParam);
            orderDao.updateOrderStatus(orderId, status);
            response.sendRedirect("admin_orders?restaurantId=" + restaurantIdParam);
        } else {
            response.sendRedirect("admin_dashboard");
        }
    }
}
