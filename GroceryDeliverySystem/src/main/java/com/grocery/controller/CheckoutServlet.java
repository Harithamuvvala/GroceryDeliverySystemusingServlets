package com.grocery.controller;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.grocery.dao.ConnectionManager;
import com.grocery.model.User;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HttpSession session = request.getSession(false);
            User user = (User) session.getAttribute("user");

            Connection con = ConnectionManager.getConnection();

            // 1️⃣ Calculate total
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT SUM(p.price * c.quantity) AS total " +
                "FROM cart c JOIN products p ON c.product_id=p.id " +
                "WHERE c.user_id=?");
            ps1.setInt(1, user.getId());
            ResultSet rs1 = ps1.executeQuery();
            rs1.next();
            double total = rs1.getDouble("total");

            // 2️⃣ Insert order
            PreparedStatement ps2 = con.prepareStatement(
                "INSERT INTO orders(user_id, total_amount, status) VALUES (?,?,?)",
                Statement.RETURN_GENERATED_KEYS);
            ps2.setInt(1, user.getId());
            ps2.setDouble(2, total);
            ps2.setString(3, "PLACED");
            ps2.executeUpdate();

            ResultSet keys = ps2.getGeneratedKeys();
            keys.next();
            int orderId = keys.getInt(1);

            // 3️⃣ Insert order items
            PreparedStatement ps3 = con.prepareStatement(
                "SELECT * FROM cart WHERE user_id=?");
            ps3.setInt(1, user.getId());
            ResultSet rs3 = ps3.executeQuery();

            while (rs3.next()) {
                PreparedStatement ps4 = con.prepareStatement(
                    "INSERT INTO order_items(order_id, product_id, quantity, price) " +
                    "SELECT ?, p.id, c.quantity, p.price FROM products p, cart c " +
                    "WHERE p.id=c.product_id AND c.id=?");

                ps4.setInt(1, orderId);
                ps4.setInt(2, rs3.getInt("id"));
                ps4.executeUpdate();
            }

            // 4️⃣ Clear cart
            PreparedStatement ps5 = con.prepareStatement(
                "DELETE FROM cart WHERE user_id=?");
            ps5.setInt(1, user.getId());
            ps5.executeUpdate();

            con.close();

            response.sendRedirect("orderSuccess.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}