package com.tap.servlet;

import java.io.IOException;

import com.tap.daoimpl.UserDAOImpl;
import com.tap.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        UserDAOImpl dao = new UserDAOImpl();
        User user = dao.getUserByUsernameAndPassword(username, password);

        if (user != null) {

            dao.updateLastLogin(user.getUserid());

            HttpSession session = request.getSession();
            session.setAttribute("loggedInUser", user);


            response.sendRedirect("restaurant");   // or home.jsp
        }
        else {
            request.setAttribute("error", "Invalid username or password");
            request.getRequestDispatcher("Login.jsp").forward(request, response);
        }
    }
}
