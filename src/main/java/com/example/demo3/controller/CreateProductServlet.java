package com.example.demo3.controller;

import com.example.demo3.entity.Account;
import com.example.demo3.entity.Product;
import com.example.demo3.entity.helper.ProductEnum;
import com.example.demo3.repository.MySQLProductRepository;
import com.example.demo3.repository.ProductRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class CreateProductServlet extends HttpServlet {

    ProductRepository productRepository = new MySQLProductRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/admin/product/form.jsp").forward(req,resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String name = req.getParameter("name");
        String description = req.getParameter("description");
        String content = req.getParameter("content");
        double price =  Double.parseDouble(req.getParameter("price"));
        String thumbnail = req.getParameter("thumbnail");
//        System.out.println(description);

        //Account loggedInAccount = (Account) req.getSession().getAttribute("account");

        Product product = new Product();
        product.setName(name);
        product.setDescription(description);
        product.setContent(content);
        product.setThumbnail(thumbnail);
        product.setPrice(price);
        product.setStatus(ProductEnum.ACTIVE);

        // Set creator nếu có login
//        if (loggedInAccount != null) {
//            product.setCreatorId(loggedInAccount.getId());
//        } else {
//            // Nếu chưa login, tránh lỗi
//            product.setCreatorId(1); // hoặc tạm set admin ID 1
//        }

        productRepository.save(product);
        resp.sendRedirect(req.getContextPath() + "/admin/product/list");
    }
}
