package com.example.demo3.controller;

import com.example.demo3.repository.MySQLProductRepository;
import com.example.demo3.repository.ProductRepository;
import com.example.demo3.entity.Product;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class ProductListServlet extends HttpServlet {
    private ProductRepository productRepository = new MySQLProductRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html; charset=UTF-8");

        try {
            // Lấy các tham số tìm kiếm từ form (list.jsp)
            String keyword = req.getParameter("keyword");
            String status = req.getParameter("status");

            // Nếu có filter thì dùng searchProducts(), ngược lại thì findAll()
            List<Product> products;

            // Nếu có keyword hoặc status -> dùng hàm lọc
            if ((keyword != null && !keyword.trim().isEmpty()) ||
                    (status != null && !status.trim().isEmpty())) {

                products = ((MySQLProductRepository) productRepository)
                        .searchProducts(keyword, status);
            } else {
                products = productRepository.findAll();
            }

            // Truyền dữ liệu sang JSP
            req.setAttribute("products", products);
            req.setAttribute("keyword", keyword);
            req.setAttribute("selectedStatus", status);
            req.getRequestDispatcher("/admin/product/list.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException(e);
        }
    }
}
