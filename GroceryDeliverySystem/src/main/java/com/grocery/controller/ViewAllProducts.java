package com.grocery.controller;



import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.grocery.dao.ProductDao;
import com.grocery.model.Product;

@WebServlet("/viewAllProducts")
public class ViewAllProducts extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            ProductDao dao = new ProductDao();
            List<Product> products = dao.findAll();

            request.setAttribute("products", products);
            request.getRequestDispatcher("viewproducts.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}