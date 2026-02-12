package com.grocery.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.grocery.dao.UserDao;
import com.grocery.model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            // ADMIN LOGIN
            if (email.equals("admin@grocery.com") && password.equals("admin")) {
//                req.getRequestDispatcher("admin.jsp").forward(req, res);
                res.sendRedirect(req.getContextPath() + "/dashboard");
            }
            // USER LOGIN
            else {
                UserDao dao = new UserDao();
                User user = dao.login(email, password);

                if (user != null) {
                    req.getSession().setAttribute("user", user);
                    res.sendRedirect("home.jsp");
                } else {
                    req.setAttribute("status", "Invalid Credentials");
                    req.getRequestDispatcher("login.jsp").forward(req, res);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}