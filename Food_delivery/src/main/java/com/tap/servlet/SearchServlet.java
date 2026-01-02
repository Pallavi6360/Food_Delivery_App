package com.tap.servlet;

import com.tap.daoimpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");
        RestaurantDAOImpl dao = new RestaurantDAOImpl();
        List<Restaurant> restaurants;

        if (keyword != null && !keyword.isEmpty()) {
            restaurants = dao.searchRestaurants(keyword); // Search by name or cuisine
        } else {
            restaurants = dao.getAllRestaurants(); // Return all if empty
        }

        request.setAttribute("restaurants", restaurants);
        request.getRequestDispatcher("Home.jsp").forward(request, response);
    }
}
