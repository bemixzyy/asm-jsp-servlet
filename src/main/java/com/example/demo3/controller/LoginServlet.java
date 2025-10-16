package com.example.demo3.controller;

import at.favre.lib.crypto.bcrypt.BCrypt;
import com.auth0.jwt.JWT;
import com.auth0.jwt.algorithms.Algorithm;

import com.example.demo3.entity.Account;
import com.example.demo3.entity.LoginInformation;
import com.example.demo3.helper.JwtHelper;
import com.example.demo3.helper.StringHelper;
import com.example.demo3.repository.AccountRepository;
import com.example.demo3.repository.MySQLAccountRepository;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.util.HashMap;
import java.io.IOException;
import java.util.ResourceBundle;


public class LoginServlet extends HttpServlet {
    private static AccountRepository accountRepository = new MySQLAccountRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/auth/login-register/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        ResourceBundle resourceBundle =  (ResourceBundle) req.getAttribute("bundle");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        LoginInformation info = new LoginInformation(username, password);

        HashMap<String, String> errors = validate(resourceBundle, info);
        if(!errors.isEmpty()){
            req.setAttribute("errors", errors);
            req.setAttribute("info", info);
            req.getRequestDispatcher("/auth/login-register/login.jsp").forward(req,resp);
        }else{
            // Xử lý đăng nhập.
            Account account = accountRepository.findByUsername(info.getUsername());
            if(account == null || account.getStatus() != 1){
                errors.put("username", "Account does not exist or has been deleted!");
            }else{
                BCrypt.Result result = BCrypt.verifyer().verify(info.getPassword().toCharArray(), account.getPasswordHash().toCharArray());
                if(!result.verified){
                    errors.put("username", "Invalid username or password!");
                }
            }
            if(errors.isEmpty()){
                // generate jwt với các giá trị cần thiết, lưu trong cookie.
                String token = JWT.create()
                        .withIssuer("hello-world")
                        .withClaim("username", account.getUsername())
                        .withClaim("email", account.getEmail())
                        .withClaim("admin", true)
                        .sign(Algorithm.HMAC256(JwtHelper.SECRET_KEY));
                Cookie cookie = new Cookie("_xkey", token);
                cookie.setPath("/");
                resp.addCookie(cookie);
                String referer = StringHelper.getCookie(req, "referer");
                if(referer != null){
                    resp.sendRedirect(referer);
                } else {
                    resp.sendRedirect("/user/profile"); // /home
                }
            } else{
                req.setAttribute("errors", errors);
                req.setAttribute("info", info);
                req.getRequestDispatcher("/auth/login-register/login.jsp").forward(req,resp);
            }
        }
    }

    private HashMap<String, String> validate(ResourceBundle resourceBundle, LoginInformation info) {
        // key, value
        // key: tên trường
        // value: thông báo lỗi của trường đó.
        HashMap<String, String> errors = new HashMap<>();
        if(info.getUsername() == null || info.getUsername().isEmpty()){
            errors.put("username", resourceBundle.getString("username.empty"));
        }
        if(info.getPassword() == null || info.getPassword().isEmpty()){
            errors.put("password", resourceBundle.getString("password.empty"));
        }
        return errors;
    }
}