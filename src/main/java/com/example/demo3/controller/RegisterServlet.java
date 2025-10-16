package com.example.demo3.controller;

import at.favre.lib.crypto.bcrypt.BCrypt;
import com.example.demo3.entity.Account;
import com.example.demo3.entity.RegisterInformation;
import com.example.demo3.repository.AccountRepository;
import com.example.demo3.repository.MySQLAccountRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.HashMap;

public class RegisterServlet extends HttpServlet {
    private static AccountRepository accountRepository = new MySQLAccountRepository();

    @Override
    protected void doGet (HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/auth/login-register/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost (HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        RegisterInformation info = new RegisterInformation(username, email, password,confirmPassword);

        HashMap<String, String> errors = validate(info);
        if(!errors.isEmpty()){
            req.setAttribute("errors", errors);
            req.setAttribute("info", info);
            req.getRequestDispatcher("/auth/login-register/register.jsp").forward(req,resp);
        }else{
            // Xử lý đăng ký
            Account account = new Account();
            account.setUsername(info.getUsername());
            account.setEmail(info.getEmail());
            account.setPasswordHash(BCrypt.withDefaults().hashToString(10, info.getPassword().toCharArray()));
            account.setStatus(1);
            account.setUsername(info.getUsername());
            accountRepository.save(account);
            resp.sendRedirect(req.getContextPath() + "/login");
        }
    }

    private HashMap<String, String> validate(RegisterInformation info) {
        // key, value
        // key: tên trường
        // value: thông báo lỗi của trường đó.
        HashMap<String, String> errors = new HashMap<>();
        if(info.getUsername() == null || info.getUsername().isEmpty()){
            errors.put("username", "Username is empty!");
        }
        if(info.getEmail() == null || info.getEmail().isEmpty()){
            errors.put("email", "Email is empty!");
        }
        if(info.getPassword() == null || info.getPassword().isEmpty()){
            errors.put("password", "Password is empty!");
        }
        if(!info.getConfirmPassword().equals(info.getPassword())){
            errors.put("confirmPassword", "Password is not the same!");
        }
        Account account = accountRepository.findByUsername(info.getUsername());
        if(account != null){
            errors.put("username", "Username  is already taken!");
        }
        return errors;
    }
}
