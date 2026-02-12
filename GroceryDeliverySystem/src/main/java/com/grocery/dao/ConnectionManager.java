package com.grocery.dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class ConnectionManager {
	 public static Connection getConnection() throws Exception {
	        Class.forName("com.mysql.cj.jdbc.Driver");
	        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/grocerydb","root","Harith@02");
	        con.setAutoCommit(true);
	        return con;
	    }

}