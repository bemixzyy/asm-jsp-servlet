package com.example.demo3.helper;

import at.favre.lib.crypto.bcrypt.BCrypt;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Base64;
import java.nio.charset.StandardCharsets;

public class StringHelper {
    // Hàm encode Base64 dạng URL (không padding = không có dấu '=' ở cuối)
    public static String base64UrlEncode(String input) {
        return Base64.getUrlEncoder().withoutPadding()
                .encodeToString(input.getBytes(StandardCharsets.UTF_8));
    }

    public static String base64UrlEncode(byte[] input) {
        return Base64.getUrlEncoder().withoutPadding()
                .encodeToString(input);
    }

    public static byte[] base64UrlDecode(String input) {
        return Base64.getUrlDecoder().decode(input);
    }

    // Tạo chữ ký HMAC-SHA256
    public static byte[] hmacSha256(String data, String secret) throws Exception {
        SecretKeySpec secretKeySpec = new SecretKeySpec(secret.getBytes(StandardCharsets.UTF_8), "HmacSHA256");
        Mac mac = Mac.getInstance("HmacSHA256");
        mac.init(secretKeySpec);
        return mac.doFinal(data.getBytes(StandardCharsets.UTF_8));
    }

    // Tạo JWT
    public static String createJWT(String headerJson, String payloadJson, String secret) throws Exception {
        String encodedHeader = base64UrlEncode(headerJson);
        String encodedPayload = base64UrlEncode(payloadJson);
        String unsignedToken = encodedHeader + "." + encodedPayload;

        // Tạo chữ ký
        byte[] signature = hmacSha256(unsignedToken, secret);
        String encodedSignature = base64UrlEncode(signature);

        return unsignedToken + "." + encodedSignature;
    }

    // Xác minh JWT
    public static boolean verifyJWT(String token, String secret) throws Exception {
        String[] parts = token.split("\\.");
        if (parts.length != 3) {
            return false;
        }

        String header = parts[0];
        String payload = parts[1];
        String signature = parts[2];

        String unsignedToken = header + "." + payload;
        byte[] expectedSignature = hmacSha256(unsignedToken, secret);
        String expectedEncodedSignature = base64UrlEncode(expectedSignature);

        return expectedEncodedSignature.equals(signature);
    }

    public static String generateMD5(String input) {
        try {
            // Get an instance of the MD5 MessageDigest algorithm
            MessageDigest md = MessageDigest.getInstance("MD5");

            // Convert the input string to a byte array using UTF-8 encoding
            byte[] messageDigest = md.digest(input.getBytes(StandardCharsets.UTF_8));

            // Convert the byte array to a hexadecimal string
            StringBuilder hexString = new StringBuilder();
            for (byte b : messageDigest) {
                // Format each byte as a two-digit hexadecimal number
                hexString.append(String.format("%02x", b));
            }
            return hexString.toString();

        } catch (NoSuchAlgorithmException e) {
            // Handle the case where MD5 algorithm is not available (highly unlikely for MD5)
            System.err.println("MD5 algorithm not found: " + e.getMessage());
            return null;
        }
    }

    // Lấy cookie từ request theo tên.
    public static String getCookie(HttpServletRequest req, String name) {
        Cookie[] cookies = req.getCookies();
        String value = null;
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if (name.equals(cookie.getName())) {
                    value = cookie.getValue();
                    break;
                }
            }
        }
        return value;
    }

    public static void main(String[] args) {
        String originalString1 = "taono1loveno2";
//        String hash = BCrypt.withDefaults().hashToString(10, originalString1.toCharArray());
//        System.out.println(hash);
        String hash = "$2a$10$RmAW8okNI1ucMtQKlSrxz.qG4bTtx4x6TsGy5bU/tP2gtMF3OPDXm";

        BCrypt.Result result = BCrypt.verifyer().verify(originalString1.toCharArray(), hash.toCharArray());
        System.out.println(result.verified);
        // $2a$10$4VOIIaUWANJKSvmDjAUesOoT36brI.jO/GHB2UdRZex84QKZFfjU2
//        String originalString2 = "taono1loveno2" + ".1234322";
//        String md5Hash2 = generateMD5(originalString2);
//        System.out.println("MD5 Hash2: " + md5Hash2);
    }

//    public static void main(String[] args)throws Exception {
//        String headerJson = "{\"alg\":\"HS256\",\"typ\":\"JWT\"}";
//        String payloadJson = "{\"sub\":\"1234567890\",\"name\":\"Nguyen Van ABC\",\"admin\":true}";
//        String secretKey = "my-secret-key";
//        String jwt = createJWT(headerJson, payloadJson, secretKey);
//        System.out.println(jwt);
//
//        boolean isValid = verifyJWT("eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxMjM0NTY3ODkwIiwibmFtZSI6Ik5ndXllbiBWYW4gQUJDIiwiYWRtaW4iOnRydWV9.FjREV6XoxHNBgOMkH_PAy1BX4KiwRARxCy7ZqiTBnmI", "another secret");
//        System.out.println("JWT is valid? " + isValid);
//    }

//    public static void main(String[] args) throws Exception {
//        // Bước 1: Tạo phần Header (dạng JSON)
//        String headerJson = "{\"alg\":\"HS256\",\"typ\":\"JWT\"}";
//
//        // Bước 2: Tạo phần Payload (dạng JSON)
//        String payloadJson = "{\"sub\":\"1234567890\",\"name\":\"Nguyen Van A\",\"admin\":true}";
//
//        // Bước 3: Khóa bí mật dùng để ký token
//        String secretKey = "my-secret-key";
//
//        // Bước 4: Tạo JWT
//        String jwt = createJWT(headerJson, payloadJson, secretKey);
//        System.out.println("Generated JWT:");
//        System.out.println(jwt);
//
//        // Bước 5: Kiểm tra JWT
//        boolean isValid = verifyJWT(jwt, secretKey);
//        System.out.println("JWT is valid? " + isValid);
//
//        // Bước 6: Thử với khóa sai
//        boolean isValidWrongKey = verifyJWT(jwt, "wrong-key");
//        System.out.println("JWT is valid with wrong key? " + isValidWrongKey);
//    }
}
