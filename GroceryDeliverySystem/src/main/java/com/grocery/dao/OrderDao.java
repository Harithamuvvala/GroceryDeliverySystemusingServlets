package com.grocery.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.grocery.model.Order;

public class OrderDao {

    // 🔹 Get orders for logged-in user
    public List<Order> getOrdersByUser(int userId) {

        List<Order> list = new ArrayList<>();

        try {
            Connection con = ConnectionManager.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT id, total_amount, status FROM orders WHERE user_id=? ORDER BY id DESC"
            );
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setTotal(rs.getDouble("total_amount"));
                o.setStatus(rs.getString("status"));
                list.add(o);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}