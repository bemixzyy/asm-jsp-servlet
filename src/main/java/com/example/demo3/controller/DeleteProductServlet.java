package com.example.demo3.controller;

import com.example.demo3.repository.MySQLProductRepository;
import com.example.demo3.repository.ProductRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class DeleteProductServlet extends HttpServlet {

    private final ProductRepository productRepository = new MySQLProductRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");

        // Nếu không có id, quay lại danh sách
        if (idParam == null || idParam.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/admin/product/list");
            return;
        }

        try {
            long id = Long.parseLong(idParam);

            boolean deleted = productRepository.delete(id);

            if (!deleted) {
                System.err.println("Không tìm thấy sản phẩm để xóa, ID = " + id);
            }

        } catch (NumberFormatException e) {
            System.err.println("ID sản phẩm không hợp lệ: " + idParam);
        }

        // Sau khi xóa, quay về danh sách
        resp.sendRedirect(req.getContextPath() + "/admin/product/list");
    }
}
