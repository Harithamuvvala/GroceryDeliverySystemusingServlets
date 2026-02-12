package com.grocery.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.grocery.dao.ProductDao;
import com.grocery.model.Product;

@WebServlet("/editproduct")
public class EditProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	 try {
             int id = Integer.parseInt(request.getParameter("id"));
             ProductDao dao = new ProductDao();
             Product product = dao.findById(id);

             request.setAttribute("product", product);
             request.getRequestDispatcher("editproduct.jsp")
                    .forward(request, response);

         } catch (Exception e) {
             e.printStackTrace();
         }
    }
}