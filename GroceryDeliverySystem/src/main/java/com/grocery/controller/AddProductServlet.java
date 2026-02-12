package com.grocery.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.grocery.dao.ProductDao;
import com.grocery.model.Product;

@WebServlet("/addProduct")
public class AddProductServlet extends HttpServlet {

    // ✅ Handle GET requests (important)
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // Redirect to add product page
        res.sendRedirect(req.getContextPath() + "/addproduct.jsp");
    }

    // ✅ Handle POST requests (form submit)
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            Product p = new Product(
                    req.getParameter("name"),
                    req.getParameter("category"),
                    Double.parseDouble(req.getParameter("price")),
                    Integer.parseInt(req.getParameter("quantity"))
            );

            ProductDao dao = new ProductDao();
            dao.addProduct(p);
            dao.commit();

            // ✅ Redirect AFTER POST (PRG pattern)
            res.sendRedirect(req.getContextPath() + "/viewAllProducts");

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect(req.getContextPath() + "/addproduct.jsp");
        }
    }
}