package com.grocery.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.grocery.dao.ConnectionManager;

@WebServlet("/updateOrderStatus")
public class UpdateOrderStatusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int orderId = Integer.parseInt(request.getParameter("orderId"));
            String status = request.getParameter("status");

            Connection con = ConnectionManager.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE orders SET status=? WHERE id=?"
            );
            ps.setString(1, status);
            ps.setInt(2, orderId);
            ps.executeUpdate();

            con.close();

            // Redirect back to admin orders
            response.sendRedirect(request.getContextPath() + "/adminOrders");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}