package com.grocery.controller;

import java.io.IOException;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.grocery.dao.CartDao;
import com.grocery.model.User;

@WebServlet("/updateCart")
public class UpdateCartServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            HttpSession session = request.getSession(false);
            User user = (User) session.getAttribute("user");

            int productId = Integer.parseInt(request.getParameter("id"));
            String action = request.getParameter("action");

            CartDao dao = new CartDao();

            if ("inc".equals(action)) {
                dao.increaseQty(user.getId(), productId);
            } else if ("dec".equals(action)) {
                dao.decreaseQty(user.getId(), productId);
            }

            response.sendRedirect("viewCart");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}