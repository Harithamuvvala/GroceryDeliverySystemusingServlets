package com.grocery.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.grocery.dao.ConnectionManager;

@WebServlet("/cancelOrder")
public class CancelOrderServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int orderId = Integer.parseInt(request.getParameter("orderId"));

            Connection con = ConnectionManager.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE orders SET status='CANCELLED' WHERE id=? AND status='PLACED'"
            );
            ps.setInt(1, orderId);
            ps.executeUpdate();

            con.close();

            response.sendRedirect(request.getContextPath() + "/userOrders");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}