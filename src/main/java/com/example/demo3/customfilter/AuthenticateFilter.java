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

public class AuthenticateFilter extends HttpFilter {
    @Override
    protected void doFilter(HttpServletRequest req, HttpServletResponse res, FilterChain chain) throws IOException, ServletException {
        // xử lý dữ liệu và quyết định việc đi tiếp hay không
        System.out.println("Process Filter.");
        boolean isLoggedIn = false;
        boolean isAdmin = false;
        String token = StringHelper.getCookie(req, "_xkey");
        if(token != null) {
            try{
                DecodedJWT jwt = JWT.require(Algorithm.HMAC256(JwtHelper.SECRET_KEY))
                        .withIssuer("hello-world")
                        .build()
                        .verify(token);
                // verified token.
                isLoggedIn = true;
                String username = jwt.getClaim("username").asString();
                isAdmin = jwt.getClaim("admin").asBoolean();
                req.setAttribute("username", username);
                req.setAttribute("admin", isAdmin);
            }catch (Exception e){
                isLoggedIn = false;
            }
        }
        if(!isLoggedIn){
            res.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            // add referer to cookie before request login.
            String referer = req.getServletPath(); // lấy link hiện tại.
            Cookie cookie = new Cookie("referer", referer);
            cookie.setPath("/");
            res.addCookie(cookie);
            res.sendRedirect("/login");
            // redirect login page.
        }else{
            // path contain /admin -> check isAdmin.
            chain.doFilter(req, res);
        }
    }
}
