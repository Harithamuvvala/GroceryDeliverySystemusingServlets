package com.grocery.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.grocery.model.User;

public class UserDao {
	Connection con;

    public boolean register(User user) throws Exception {
        con = ConnectionManager.getConnection();
        PreparedStatement ps = con.prepareStatement(
                "insert into users(name,email,password,mobile,address) values(?,?,?,?,?)");

        ps.setString(1, user.getName());
        ps.setString(2, user.getEmail());
        ps.setString(3, user.getPassword());
        ps.setString(4, user.getMobile());
        ps.setString(5, user.getAddress());

        return ps.executeUpdate() > 0;
    }

    public User login(String email, String password) throws Exception {
        con = ConnectionManager.getConnection();
        PreparedStatement ps = con.prepareStatement(
                "select * from users where email=? and password=?");

        ps.setString(1, email);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            User u = new User();
            u.setId(rs.getInt(1));
            u.setName(rs.getString(2));
            u.setEmail(rs.getString(3));
            return u;
        }
        return null;
    }

    public void commit() throws Exception { con.commit(); }
    public void rollback() throws Exception { con.rollback(); }
}