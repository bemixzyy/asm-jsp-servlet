package com.example.demo3.customfilter;

import com.auth0.jwt.JWT;
import com.auth0.jwt.algorithms.Algorithm;
import com.auth0.jwt.interfaces.DecodedJWT;
import com.example.demo3.helper.JwtHelper;
import com.example.demo3.helper.StringHelper;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class AdminFilter extends HttpFilter {
    @Override
    protected void doFilter(HttpServletRequest req, HttpServletResponse res, FilterChain chain) throws IOException, ServletException {
        // xử lý dữ liệu và quyết định việc đi tiếp hay không
        System.out.println("Process Admin Filter.");
        boolean isAdmin = false;
        isAdmin = (boolean) req.getAttribute("admin");
        if(!isAdmin){
            res.setStatus(HttpServletResponse.SC_FORBIDDEN);
            // add referer to cookie before request login.
            String referer = req.getServletPath(); // lấy link hiện tại.
            Cookie cookie = new Cookie("referer", referer);
            cookie.setPath("/");
            res.addCookie(cookie);
            res.sendRedirect("/login");
        }else{
            // path contain /admin -> check isAdmin.
            chain.doFilter(req, res);
        }
    }
}
