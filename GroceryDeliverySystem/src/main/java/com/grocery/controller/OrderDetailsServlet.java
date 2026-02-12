package com.grocery.controller;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.grocery.dao.ConnectionManager;

@WebServlet("/orderDetails")
public class OrderDetailsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int orderId = Integer.parseInt(request.getParameter("orderId"));

            Connection con = ConnectionManager.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT p.name, oi.quantity, oi.price " +
                "FROM order_items oi " +
                "JOIN products p ON oi.product_id=p.id " +
                "WHERE oi.order_id=?"
            );
            ps.setInt(1, orderId);

            ResultSet rs = ps.executeQuery();

            List<String[]> items = new ArrayList<>();
            while (rs.next()) {
                items.add(new String[]{
                    rs.getString(1),
                    rs.getString(2),
                    rs.getString(3)
                });
            }

            con.close();

            request.setAttribute("items", items);
            request.setAttribute("orderId", orderId);

            request.getRequestDispatcher("orderDetails.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}