package com.grocery.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.grocery.dao.UserDao;
import com.grocery.model.User;

@WebServlet("/userRegister")
public class UserRegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            User user = new User(
                request.getParameter("name"),
                request.getParameter("email"),
                request.getParameter("password"),
                request.getParameter("mobile"),
                request.getParameter("address")
            );

            UserDao dao = new UserDao();
            boolean status = dao.register(user);

            if (status) {
                // ✅ SUCCESS → REDIRECT TO LOGIN PAGE
                response.sendRedirect("userlogin.jsp");
            } else {
                // ❌ FAILURE → BACK TO REGISTER PAGE
                response.sendRedirect("userRegister.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("userRegister.jsp");
        }
    }
}