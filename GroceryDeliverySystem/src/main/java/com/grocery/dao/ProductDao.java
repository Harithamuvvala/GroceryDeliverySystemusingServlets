package com.grocery.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.grocery.model.Product;

public class ProductDao {
	  Connection con;

	    public void addProduct(Product p) throws Exception {
	        con = ConnectionManager.getConnection();
	        PreparedStatement ps = con.prepareStatement(
	                "insert into products(name,category,price,quantity) values(?,?,?,?)");

	        ps.setString(1, p.getName());
	        ps.setString(2, p.getCategory());
	        ps.setDouble(3, p.getPrice());
	        ps.setInt(4, p.getQuantity());
	        ps.executeUpdate();
	    }

	    public List<Product> findAll() throws Exception {
	        con = ConnectionManager.getConnection();
	        ResultSet rs = con.prepareStatement("select * from products").executeQuery();
	        List<Product> list = new ArrayList<>();

	        while (rs.next()) {
	            Product p = new Product();
	            p.setId(rs.getInt(1));
	            p.setName(rs.getString(2));
	            p.setCategory(rs.getString(3));
	            p.setPrice(rs.getDouble(4));
	            p.setQuantity(rs.getInt(5));
	            list.add(p);
	        }
	        return list;
	        
	    }

//	    public void delete(int id) throws Exception {
//	        con = ConnectionManager.getConnection();
//	        PreparedStatement ps = con.prepareStatement("delete from products where id=?");
//	        ps.setInt(1, id);
//	        ps.executeUpdate();
//	    }
	    

	    
	    public void update(Product p) throws Exception {

	        Connection con = ConnectionManager.getConnection();
	        PreparedStatement ps =
	            con.prepareStatement(
	              "update products set name=?, category=?, price=?, quantity=? where id=?");

	        ps.setString(1, p.getName());
	        ps.setString(2, p.getCategory());
	        ps.setDouble(3, p.getPrice());
	        ps.setInt(4, p.getQuantity());
	        ps.setInt(5, p.getId());

	        ps.executeUpdate();

//	        ps.close();
	        con.close();
	    }


	    public void commit() throws Exception { con.commit(); }

		public void deleteById(int id) throws Exception {
			 Connection con = ConnectionManager.getConnection();
		        PreparedStatement ps =
		                con.prepareStatement("delete from products where id=?");
		        ps.setInt(1, id);
		        ps.executeUpdate();
		        ps.close();
		        con.close();
			
		}

		public Product findById(int id) throws Exception {
			
			        Connection con = ConnectionManager.getConnection();
			        PreparedStatement ps =
			                con.prepareStatement("select * from products where id=?");
			        ps.setInt(1, id);
			        ResultSet rs = ps.executeQuery();

			        Product p = null;
			        if (rs.next()) {
			            p = new Product();
			            p.setId(rs.getInt("id"));
			            p.setName(rs.getString("name"));
			            p.setCategory(rs.getString("category"));
			            p.setPrice(rs.getDouble("price"));
			            p.setQuantity(rs.getInt("quantity"));
			        }
			        con.close();
			        return p;
			    
		}

}