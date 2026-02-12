package com.grocery.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CartDao {
	 public void increaseQty(int userId, int productId) throws Exception {
	        Connection con = ConnectionManager.getConnection();
	        PreparedStatement ps = con.prepareStatement(
	            "update cart set quantity = quantity + 1 where user_id=? and product_id=?"
	        );
	        ps.setInt(1, userId);
	        ps.setInt(2, productId);
	        ps.executeUpdate();
	        con.close();
	    }

	    public void decreaseQty(int userId, int productId) throws Exception {
	        Connection con = ConnectionManager.getConnection();
	        PreparedStatement ps = con.prepareStatement(
	            "update cart set quantity = quantity - 1 where user_id=? and product_id=? and quantity > 1"
	        );
	        ps.setInt(1, userId);
	        ps.setInt(2, productId);
	        ps.executeUpdate();
	        con.close();
	    }

	    public void removeItem(int userId, int productId) throws Exception {
	        Connection con = ConnectionManager.getConnection();
	        PreparedStatement ps = con.prepareStatement(
	            "delete from cart where user_id=? and product_id=?"
	        );
	        ps.setInt(1, userId);
	        ps.setInt(2, productId);
	        ps.executeUpdate();
	        con.close();
	    }

	    public ResultSet viewCart(Connection con, int userId) throws Exception {
	        PreparedStatement ps = con.prepareStatement(
	            "select p.id,p.name,p.price,c.quantity " +
	            "from cart c join products p on c.product_id=p.id " +
	            "where c.user_id=?"
	        );
	        ps.setInt(1, userId);
	        return ps.executeQuery();
	    }

}