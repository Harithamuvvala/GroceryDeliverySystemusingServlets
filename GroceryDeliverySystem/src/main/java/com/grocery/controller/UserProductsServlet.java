package com.grocery.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.grocery.dao.ProductDao;

@WebServlet("/userProducts")
public class UserProductsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            ProductDao dao = new ProductDao();
            request.setAttribute("products", dao.findAll());
            request.getRequestDispatcher("userproducts.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}