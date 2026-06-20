package com.food.controller;

import java.io.IOException;

import com.food.dao.MenuDao;
import com.food.dao.implementation.MenuDaoImpl;
import com.food.model.AdminUser;
import com.food.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AdminUpdateMenuServlet")
public class AdminUpdateMenuServlet extends HttpServlet {
    private MenuDao menuDao;

    @Override
    public void init() throws ServletException {
        menuDao = new MenuDaoImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInAdmin") == null) {
            response.sendRedirect("admin_login.html");
            return;
        }

        try {
            int menuId = Integer.parseInt(request.getParameter("menuId"));
            int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
            double price = Double.parseDouble(request.getParameter("price"));
            int discount = Integer.parseInt(request.getParameter("discount"));
            boolean isAvailable = request.getParameter("isAvailable") != null;

            // Fetch the existing menu to preserve other fields
            Menu menu = menuDao.getMenu(menuId);
            if (menu != null && menu.getRestaurantId() == restaurantId) {
                menu.setPrice(price);
                menu.setDiscount(discount);
                menu.setAvailable(isAvailable);
                
                menuDao.updateMenu(menu);
            }

            response.sendRedirect("admin_manage_menu?restaurantId=" + restaurantId + "&success=true");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard?error=invalid_update");
        }
    }
}
