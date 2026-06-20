package com.food.controller;

import com.food.dao.MenuDao;
import com.food.dao.implementation.MenuDaoImpl;
import com.food.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/AdminAddMenuServlet")
public class AdminAddMenuServlet extends HttpServlet {
    private MenuDao menuDao;

    @Override
    public void init() throws ServletException {
        menuDao = new MenuDaoImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        // Uncomment in production to enforce login
        // if (session == null || session.getAttribute("loggedInAdmin") == null) {
        //     response.sendRedirect("admin_login.html?error=unauthorized");
        //     return;
        // }

        try {
            int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
            String itemName = request.getParameter("itemName");
            String description = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            boolean isAvailable = request.getParameter("isAvailable") != null;
            String category = request.getParameter("category");
            String imagePath = request.getParameter("imagePath");
            
            String discountParam = request.getParameter("discount");
            int discount = (discountParam != null && !discountParam.isEmpty()) ? Integer.parseInt(discountParam) : 0;

            Menu menu = new Menu();
            menu.setRestaurantId(restaurantId);
            menu.setItemName(itemName);
            menu.setDescription(description);
            menu.setPrice(price);
            menu.setAvailable(isAvailable);
            menu.setCategory(category);
            menu.setImagePath(imagePath);
            menu.setDiscount(discount);

            menuDao.addMenu(menu);

            response.sendRedirect("admin_manage_menu?restaurantId=" + restaurantId + "&success=true");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_add_menu.jsp?error=invalid");
        }
    }
}
