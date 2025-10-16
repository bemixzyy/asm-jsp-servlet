package com.example.demo3.controller;

import com.auth0.jwt.JWT;
import com.auth0.jwt.algorithms.Algorithm;
import com.auth0.jwt.interfaces.DecodedJWT;
import com.example.demo3.entity.Account;
import com.example.demo3.helper.JwtHelper;
import com.example.demo3.helper.StringHelper;
import com.example.demo3.repository.AccountRepository;
import com.example.demo3.repository.MySQLAccountRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class ProfileServlet extends HttpServlet {
    private static final AccountRepository accountRepository = new MySQLAccountRepository();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Gửi thông tin sang JSP
        //req.setAttribute("account", account);
        // Lấy token từ cookie
        String token = StringHelper.getCookie(req, "_xkey");

        if (token == null || token.isEmpty()) {
            // Chưa đăng nhập
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            // Giải mã JWT
            DecodedJWT decoded = JWT.require(Algorithm.HMAC256(JwtHelper.SECRET_KEY))
                    .withIssuer("hello-world")
                    .build()
                    .verify(token);

            // Lấy username từ JWT
            String username = decoded.getClaim("username").asString();

            // Lấy thông tin tài khoản từ DB
            Account account = accountRepository.findByUsername(username);

            if (account == null) {
                resp.sendRedirect(req.getContextPath() + "/login");
                return;
            }

            // Gửi dữ liệu sang JSP
            req.setAttribute("account", account);
            req.getRequestDispatcher("/admin/profile.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            // Token không hợp lệ hoặc hết hạn
            resp.sendRedirect(req.getContextPath() + "/login");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        super.doPost(req, resp);
    }
}