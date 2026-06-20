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

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int menuId = Integer.parseInt(request.getParameter("menuId"));
            int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
            String itemName = request.getParameter("itemName");
            double price = Double.parseDouble(request.getParameter("price"));
            int discount = Integer.parseInt(request.getParameter("discount"));
            String imagePath = request.getParameter("imagePath");

            // Calculate discounted price
            double finalPrice = price - (price * discount / 100.0);

            HttpSession session = request.getSession();
            Cart cart = (Cart) session.getAttribute("cart");
            if (cart == null) {
                cart = new Cart();
                session.setAttribute("cart", cart);
            }

            CartItem item = new CartItem(menuId, restaurantId, itemName, finalPrice, 1, imagePath);
            cart.addItem(item);

            // Redirect back to the menu page
            response.sendRedirect("MenuServlet?restaurantId=" + restaurantId + "&added=true");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home");
        }
    }
}
