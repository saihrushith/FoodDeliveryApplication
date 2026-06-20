package com.food.controller;

import com.food.dao.AdminUserDao;
import com.food.dao.implementation.AdminUserDaoImpl;
import com.food.model.AdminUser;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/AdminSignupServlet")
public class AdminSignupServlet extends HttpServlet {
    private AdminUserDao adminUserDao;

    @Override
    public void init() throws ServletException {
        adminUserDao = new AdminUserDaoImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        AdminUser newAdmin = new AdminUser();
        newAdmin.setUsername(username);
        newAdmin.setEmail(email);
        newAdmin.setPassword(password); // Should be hashed!

        adminUserDao.addAdmin(newAdmin);

        response.sendRedirect("admin_login.html?signup=success");
    }
}
