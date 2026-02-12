package com.grocery.controller;



import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

import com.grocery.dao.CartDao;
import com.grocery.model.User;

@WebServlet("/removeFromCart")
public class RemoveFromCartServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            HttpSession session = request.getSession(false);
            User user = (User) session.getAttribute("user");

            int productId = Integer.parseInt(request.getParameter("id"));

            CartDao dao = new CartDao();
            dao.removeItem(user.getId(), productId);

            response.sendRedirect("viewCart");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}