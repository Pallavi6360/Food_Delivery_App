package com.tap.servlet;

import java.io.IOException;
import java.util.List;

import com.tap.daoimpl.MenuDAOImpl;
import com.tap.model.Menu;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idParam = req.getParameter("restaurantId");

        if (idParam == null) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "restaurantId is missing");
            return;
        }

        int restaurantId = Integer.parseInt(idParam);

        MenuDAOImpl menuDAO = new MenuDAOImpl();
        List<Menu> menus = menuDAO.getMenusByRestaurant(restaurantId);

        req.setAttribute("menus", menus);
        req.setAttribute("restaurantid", restaurantId);

        RequestDispatcher rd = req.getRequestDispatcher("menu.jsp");
        rd.forward(req, resp);
    }
}
