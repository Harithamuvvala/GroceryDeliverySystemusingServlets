package com.grocery.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.grocery.dao.ConnectionManager;
import com.grocery.model.User;

@WebServlet("/addToCart")
public class AddToCartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // 1️⃣ Check session
            HttpSession session = request.getSession(false);
            if (session == null) {
                response.sendRedirect("userlogin.jsp");
                return;
            }

            User user = (User) session.getAttribute("user");
            if (user == null) {
                response.sendRedirect("userlogin.jsp");
                return;
            }

            // 2️⃣ Read product id
            int productId = Integer.parseInt(request.getParameter("id"));

            // 3️⃣ Insert into cart
            Connection con = ConnectionManager.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "insert into cart(user_id, product_id, quantity) values (?,?,1)"
            );

            ps.setInt(1, user.getId());
            ps.setInt(2, productId);
            ps.executeUpdate();
            con.close();

            // 4️⃣ Redirect back
            response.sendRedirect("userProducts");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}