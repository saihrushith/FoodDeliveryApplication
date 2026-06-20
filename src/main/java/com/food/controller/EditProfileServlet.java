package com.food.controller;

import com.food.dao.UserDao;
import com.food.dao.implementation.UserDaoImpl;
import com.food.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/EditProfileServlet")
public class EditProfileServlet extends HttpServlet {
    private UserDao userDao;

    @Override
    public void init() throws ServletException {
        userDao = new UserDaoImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        
        if (loggedInUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String newImageUrl = request.getParameter("profileImageUrl");
        
        if (newImageUrl != null && !newImageUrl.trim().isEmpty()) {
            boolean success = userDao.updateProfileImage(loggedInUser.getUserId(), newImageUrl.trim());
            if (success) {
                // Update session object
                loggedInUser.setProfileImageUrl(newImageUrl.trim());
                session.setAttribute("loggedInUser", loggedInUser);
            }
        }
        
        // Redirect back to where they came from
        String referer = request.getHeader("Referer");
        if (referer != null && referer.contains("menu")) {
            response.sendRedirect("menu.jsp");
        } else {
            response.sendRedirect("home");
        }
    }
}
