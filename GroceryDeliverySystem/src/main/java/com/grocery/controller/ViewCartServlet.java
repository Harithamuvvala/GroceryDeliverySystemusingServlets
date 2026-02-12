package com.grocery.controller;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.grocery.dao.ConnectionManager;
import com.grocery.model.Product;
import com.grocery.model.User;

@WebServlet("/viewCart")
public class ViewCartServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HttpSession session = request.getSession(false);
            User user = (User) session.getAttribute("user");

            if (user == null) {
                response.sendRedirect("userlogin.jsp");
                return;
            }

            Connection con = ConnectionManager.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "select p.id, p.name, p.price, c.quantity " +
                "from cart c join products p on c.product_id=p.id " +
                "where c.user_id=?"
            );

            ps.setInt(1, user.getId());
            ResultSet rs = ps.executeQuery();

            List<Product> cartItems = new ArrayList<>();
            double total = 0;

            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                p.setPrice(rs.getDouble("price"));
                p.setQuantity(rs.getInt("quantity"));

                total += p.getPrice() * p.getQuantity();
                cartItems.add(p);
            }

            request.setAttribute("cartItems", cartItems);
            request.setAttribute("total", total);

            con.close();

            request.getRequestDispatcher("cart.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}