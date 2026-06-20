package com.food.controller;

import java.io.IOException;

import com.food.dao.AdminUserDao;
import com.food.dao.implementation.AdminUserDaoImpl;
import com.food.model.AdminUser;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {
    private AdminUserDao adminUserDao;

    @Override
    public void init() throws ServletException {
        adminUserDao = new AdminUserDaoImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password"); 

        AdminUser admin = adminUserDao.authenticate(username, password);

        if (admin != null) {
            HttpSession session = request.getSession();
            session.setAttribute("loggedInAdmin", admin);
            response.sendRedirect("admin_dashboard");
        } else {
            response.sendRedirect("admin_login.html?error=invalid");
        }
    }
}
