package com.tap.servlet;

import java.io.IOException;
import com.tap.dao.MenuDAO;
import com.tap.daoimpl.MenuDAOImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        Cart cart = (Cart) session.getAttribute("cart");

        // SAFELY parse restaurantId
        String restaurantIdStr = req.getParameter("restaurantid");
        Integer restaurantId = null;
        if (restaurantIdStr != null) {
            try {
                restaurantId = Integer.parseInt(restaurantIdStr);
            } catch (NumberFormatException e) {
                restaurantId = null;
            }
        }

        Integer currentRestaurantId = (Integer) session.getAttribute("restaurantid");

        // If cart is empty or restaurant changed → create new cart
        if (cart == null || currentRestaurantId == null || !restaurantId.equals(currentRestaurantId)) {
            cart = new Cart();
            session.setAttribute("cart", cart);
            session.setAttribute("restaurantid", restaurantId);
        }

        String action = req.getParameter("action");

        try {
            if (action != null) {
                switch (action) {
                    case "add":
                        addItemToCart(req, cart);
                        break;

                    case "update":
                        updateCartItem(req, cart);
                        break;

                    case "remove":
                        removeCartItem(req, cart);
                        break;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Forward to JSP
        req.getRequestDispatcher("/Cart.jsp").forward(req, resp);
    }

    // Helper to safely parse integers
    private Integer parseIntegerSafe(String param) {
        if (param == null) return null;
        try {
            return Integer.parseInt(param);
        } catch (NumberFormatException e) {
            return null;
        }
    }

    // ADD ITEM
    private void addItemToCart(HttpServletRequest req, Cart cart) throws ClassNotFoundException {
        Integer itemId = parseIntegerSafe(req.getParameter("menuId"));
        Integer quantity = parseIntegerSafe(req.getParameter("quantity"));

        if (itemId == null || quantity == null || quantity <= 0) return;

        MenuDAO menuDAO = new MenuDAOImpl();
        Menu menuItem = menuDAO.getMenu(itemId);

        if (menuItem != null) {
            CartItem item = new CartItem(
                    menuItem.getMenuId(),
                    menuItem.getRestaurantid(),
                    menuItem.getName(),
                    quantity,
                    menuItem.getPrice()
            );
            cart.addItem(item);
        }
    }

    // UPDATE ITEM
    private void updateCartItem(HttpServletRequest req, Cart cart) {
        Integer itemId = parseIntegerSafe(req.getParameter("itemId"));
        Integer quantity = parseIntegerSafe(req.getParameter("quantity"));

        if (itemId == null || quantity == null || quantity < 0) return;

        cart.updateItem(itemId, quantity);
    }

    // REMOVE ITEM
    private void removeCartItem(HttpServletRequest req, Cart cart) {
        Integer itemId = parseIntegerSafe(req.getParameter("itemId"));
        if (itemId == null) return;

        cart.removeItem(itemId);
    }
}
