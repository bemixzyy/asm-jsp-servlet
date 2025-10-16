package com.example.demo3.helper;

import com.auth0.jwt.JWT;
import com.auth0.jwt.algorithms.Algorithm;
import com.auth0.jwt.interfaces.DecodedJWT;

public class JwtHelper {
    public static String SECRET_KEY = "secret";

    public static void main(String[] args) {
        String token = JWT.create()
                .withIssuer("hello-world")
                .withClaim("username", "bemixzyy")
                .withClaim("email", "bemixzyy@gmail.com")
                .withClaim("admin", true)
                .sign(Algorithm.HMAC256(SECRET_KEY));
        System.out.println(token);

        DecodedJWT jwt = JWT.require(Algorithm.HMAC256(SECRET_KEY))
                .withIssuer("hello-world")
                .build()
                .verify(token);
        System.out.println("Verification Token: " + jwt);
        String username = jwt.getClaim("username").asString();
        System.out.println(username);
    }
}
