package com.food.controller;

import com.food.dao.MenuDao;
import com.food.dao.implementation.MenuDaoImpl;
import com.food.model.Menu;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/search")
public class SearchMenuServlet extends HttpServlet {
    private MenuDao menuDao;

    @Override
    public void init() {
        menuDao = new MenuDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        
        if (keyword != null && !keyword.trim().isEmpty()) {
            List<Menu> searchResults = menuDao.searchMenusByKeyword(keyword);
            request.setAttribute("searchResults", searchResults);
            request.setAttribute("keyword", keyword);
        }
        
        request.getRequestDispatcher("search_results.jsp").forward(request, response);
    }
}
