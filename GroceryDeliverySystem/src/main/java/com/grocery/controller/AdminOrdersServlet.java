package com.grocery.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.grocery.dao.ConnectionManager;

@WebServlet("/adminOrders")
public class AdminOrdersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Connection con = ConnectionManager.getConnection();

            ResultSet rs = con.prepareStatement(
                "SELECT o.id, u.name, o.total_amount, o.status " +
                "FROM orders o JOIN users u ON o.user_id = u.id"
            ).executeQuery();

            List<String[]> orders = new ArrayList<>();

            while (rs.next()) {
                orders.add(new String[]{
                    rs.getString(1), // order id
                    rs.getString(2), // user name
                    rs.getString(3), // total
                    rs.getString(4)  // status
                });
            }

            con.close();

            // IMPORTANT: set attribute
            request.setAttribute("orders", orders);

            // forward to JSP
            request.getRequestDispatcher("adminOrders.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}