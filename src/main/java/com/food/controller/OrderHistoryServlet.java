package com.food.controller;

import com.food.dao.OrderTableDao;
import com.food.dao.implementation.OrderTableDaoImpl;
import com.food.model.OrderTable;
import com.food.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/orderHistory")
public class OrderHistoryServlet extends HttpServlet {
    
    private OrderTableDao orderDao;

    @Override
    public void init() {
        orderDao = new OrderTableDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User loggedInUser = (User) session.getAttribute("loggedInUser");

        if (loggedInUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<OrderTable> orders = orderDao.getOrdersByUser(loggedInUser.getUserId());
        request.setAttribute("orders", orders);

        request.getRequestDispatcher("order_history.jsp").forward(request, response);
    }
}
