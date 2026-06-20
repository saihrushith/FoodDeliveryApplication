package com.food.controller;

import com.food.dao.UserDao;
import com.food.dao.implementation.UserDaoImpl;
import com.food.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/CheckUserServlet")
public class CheckUserServlet extends HttpServlet {
    private UserDao userDao;

    @Override
    public void init() throws ServletException {
        userDao = new UserDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String type = request.getParameter("type");
        String value = request.getParameter("value");
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        boolean exists = false;
        
        if ("username".equals(type)) {
            User user = userDao.getUserByUsername(value);
            exists = (user != null);
        } else if ("email".equals(type)) {
            User user = userDao.getUserByEmail(value);
            exists = (user != null);
        }
        
        response.getWriter().write("{\"exists\": " + exists + "}");
    }
}
