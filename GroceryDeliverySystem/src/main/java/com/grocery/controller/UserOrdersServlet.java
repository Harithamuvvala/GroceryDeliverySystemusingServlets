package com.grocery.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.grocery.dao.OrderDao;
import com.grocery.model.Order;
import com.grocery.model.User;

@WebServlet("/userOrders")
public class UserOrdersServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        User user = (User) session.getAttribute("user");

        OrderDao dao = new OrderDao();
        List<Order> orders = dao.getOrdersByUser(user.getId());

        req.setAttribute("orders", orders);
        req.getRequestDispatcher("userOrders.jsp").forward(req, resp);
    }
}