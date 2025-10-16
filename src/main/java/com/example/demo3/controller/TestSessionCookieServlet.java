package com.example.demo3.controller;

//import com.example.demo3.helper.JwtHelper;
//import com.auth0.jwt.JWT;
//import com.auth0.jwt.algorithms.Algorithm;
//import com.auth0.jwt.interfaces.DecodedJWT;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;

public class TestSessionCookieServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
////        HttpSession session = req.getSession();
////        String username = String.valueOf(session.getAttribute("username"));
////        resp.getWriter().println(username);
//        // lấy jwt, verify và lấy các thông tin cần thiết.
//        // Lấy danh sách tất cả cookie từ request
//        Cookie[] cookies = req.getCookies();
//        String token = "";
//        if (cookies != null) {
//            for (Cookie cookie : cookies) {
//                if ("_xkey".equals(cookie.getName())) {
//                    token = cookie.getValue();
//                    break;
//                }
//            }
//        }
//        resp.getWriter().write("token: " + token);
//
//        try{
//            DecodedJWT jwt = JWT.require(Algorithm.HMAC256(JwtHelper.SECRET_KEY))
//                    .withIssuer("hello-world")
//                    .build()
//                    .verify(token);
//            System.out.println("Verification Token: " + jwt);
//            String username = jwt.getClaim("username").asString();
//            boolean isAdmin = jwt.getClaim("admin").asBoolean();
//            System.out.println(username);
//            System.out.println("admin: " + isAdmin);
//        }catch (Exception e){
//            resp.getWriter().write("Can't verify token!");
//        }
//
//    }
        resp.getWriter().println("Test profile");
    }
}
