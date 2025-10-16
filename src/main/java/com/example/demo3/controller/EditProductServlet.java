package com.example.demo3.controller;

import com.example.demo3.entity.Product;
import com.example.demo3.entity.helper.ProductEnum;
import com.example.demo3.repository.MySQLProductRepository;
import com.example.demo3.repository.ProductRepository;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class EditProductServlet extends HttpServlet {

    private final ProductRepository productRepository = new MySQLProductRepository();

    // Hiển thị form sửa sản phẩm
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/admin/product/list");
            return;
        }

        try {
            long id = Long.parseLong(idParam);
            Product product = productRepository.findById(id);

            if (product == null) {
                // Nếu không tìm thấy sản phẩm
                resp.sendRedirect(req.getContextPath() + "/admin/product/list");
                return;
            }

            req.setAttribute("product", product);
            req.setAttribute("statuses", ProductEnum.values());
            RequestDispatcher dispatcher = req.getRequestDispatcher("/admin/product/edit-form.jsp");
            dispatcher.forward(req, resp);

        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/admin/product/list");
        }
    }

    // Xử lý khi người dùng nhấn "Cập nhật sản phẩm"
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        try {
            long id = Long.parseLong(req.getParameter("id"));
            String name = req.getParameter("name");
            String description = req.getParameter("description");
            String content = req.getParameter("content");
            double price = Double.parseDouble(req.getParameter("price"));
            String thumbnail = req.getParameter("thumbnail");

            Product existing = productRepository.findById(id);
            if (existing == null) {
                resp.sendRedirect(req.getContextPath() + "/admin/product/list");
                return;
            }

            existing.setName(name);
            existing.setDescription(description);
            existing.setContent(content);
            existing.setPrice(price);
            existing.setThumbnail(thumbnail);
            // Giữ nguyên trạng thái hiện tại
            existing.setStatus(ProductEnum.ACTIVE);

            productRepository.update(id, existing);

            resp.sendRedirect(req.getContextPath() + "/admin/product/list");

        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/admin/product/list");
        }
    }
}