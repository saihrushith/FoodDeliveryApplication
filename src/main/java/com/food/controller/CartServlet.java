package com.food.controller;

import com.food.model.Cart;
import com.food.model.CartItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        String action = request.getParameter("action");

        try {
            if ("add".equals(action)) {
                int menuId = Integer.parseInt(request.getParameter("menuId"));
                int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
                
                Integer currentRestaurantId = (Integer) session.getAttribute("restaurantId");
                if (currentRestaurantId == null || currentRestaurantId != restaurantId) {
                    cart = new Cart();
                    session.setAttribute("cart", cart);
                    session.setAttribute("restaurantId", restaurantId);
                }

                String name = request.getParameter("name");
                double price = Double.parseDouble(request.getParameter("price"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));
                String imagePath = request.getParameter("imagePath");

                CartItem item = new CartItem(menuId, restaurantId, name, price, quantity, imagePath);
                cart.addItem(item);

                // Redirect back to menu with restaurant ID
                response.sendRedirect("MenuServlet?restaurantId=" + restaurantId + "&added=true");
            } else if ("update".equals(action)) {
                int menuId = Integer.parseInt(request.getParameter("menuId"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));

                cart.updateItem(menuId, quantity);
                response.sendRedirect("cart.jsp");
            } else if ("delete".equals(action)) {
                int menuId = Integer.parseInt(request.getParameter("menuId"));

                cart.removeItem(menuId);
                response.sendRedirect("cart.jsp");
            } else {
                response.sendRedirect("cart.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("cart.jsp");
        }
    }
}
