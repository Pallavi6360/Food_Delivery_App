package com.tap.servlet;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;


import com.tap.dao.OrderItemDAO;
import com.tap.dao.OrdersDAO;
import com.tap.daoimpl.OrderItemDAOImpl;
import com.tap.daoimpl.OrdersDAOImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.OrderItem;
import com.tap.model.Orders;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(); // create session if not exists
        User user = (User) session.getAttribute("loggedInUser");

        // ✅ Check if user is logged in
        if (user == null) {
            resp.sendRedirect("Login.jsp");
            return;
        }

        // ✅ Get cart
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null || cart.getItems().isEmpty()) {
            resp.sendRedirect("Cart.jsp");
            return;
        }

        // ✅ Get checkout form data
        String address = req.getParameter("address");
        String paymentMethod = req.getParameter("paymentMethod");

        OrdersDAO ordersDAO = new OrdersDAOImpl();
        OrderItemDAO orderItemDAO = new OrderItemDAOImpl();

        // ✅ Create order
        Orders order = new Orders();
        order.setUserId(user.getUserid());
        order.setOrderDate(LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        order.setAddress(address);
        order.setPaymentMode(paymentMethod);
        order.setTotalAmount(cart.getTotalAmount());
        order.setStatus("Placed");

        if (session.getAttribute("restaurantid") != null) {
            order.setRestaurantId((Integer) session.getAttribute("restaurantid"));
        }

        // ✅ Save order
        int orderId = ordersDAO.addOrder(order);
        order.setOrderId(orderId);

        // ✅ Save order items
        for (CartItem c : cart.getItems().values()) {
            OrderItem item = new OrderItem();
            item.setOrderId(orderId);
            item.setMenuId(c.getMenuId());
            item.setQuantity(c.getQuantity());
            item.setSubtotal(c.getPrice() * c.getQuantity());
            orderItemDAO.addOrderItem(item);
        }

        // ✅ Save items before clearing cart
        var items = cart.getItems().values();

        // ✅ Clear cart
        session.removeAttribute("cart");

        // ✅ Forward to order confirmation
        req.setAttribute("order", order);
        req.setAttribute("orderItems", items);
        req.getRequestDispatcher("thankyou.jsp").forward(req, resp);
    }
}
