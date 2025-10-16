<%--
  Created by IntelliJ IDEA.
  User: nguyenminhkhue
  Date: 23/9/25
  Time: 11:04
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.HashMap" %>
<%
    String username = "";
    HashMap<String, String> errors = new HashMap<>();

    if (request.getAttribute("username") != null) {
        username = (String) request.getAttribute("username");
    }

    if (request.getAttribute("errors") != null) {
        errors = (HashMap<String, String>) request.getAttribute("errors");
    }
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap');
    </style>
    <script src="${pageContext.request.contextPath}/static/tailwind-config.js"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/page/login-register.css">
    <script src="https://unpkg.com/feather-icons"></script>
</head>
<body class="bg-gradient-to-br from-gray-900 to-gray-800 min-h-screen flex items-center justify-center p-4">
<div class="w-full max-w-md">
    <div class="text-center mb-8">
        <div class="flex items-center justify-center mb-4">
            <i data-feather="layers" class="text-primary-400 w-12 h-12 mr-3"></i>
            <span class="text-white text-3xl font-bold">ArtVault</span>
        </div>
        <h2 class="text-2xl font-bold text-white mb-2">Chào mừng trở lại</h2>
        <p class="text-white/80">Đăng nhập vào tài khoản của bạn</p>
    </div>
    <!-- Login Form -->
    <div id="loginForm" class="bg-gray-800/50 backdrop-blur-md glass-effect-auth rounded-2xl p-8 shadow-2xl">
        <div class="text-center mb-8">
            <% if (errors.size() > 0) { %>
            <span class="msg-error-auth">
                * Đăng nhập thất bại. Vui lòng kiểm tra lại thông tin!
            </span>
            <% } %>
        </div>

        <form action="/login" method="post" class="space-y-6">
            <div>
                <label class="block text-white/90 text-sm font-medium mb-2">Tên đăng nhập *</label>
                <input
                        type="text" name="username"
                        value="<%= username %>"
                        placeholder="your username"
                        class="w-full px-4 py-3 bg-white/10 text-white rounded-lg placeholder-white/60 focus:outline-none focus:ring-2 focus:border-transparent transition-all duration-200
                        <%= errors.containsKey("username") ? " border-red-500 ring-red-500 focus:ring-red-500" : " border-gray-300" %>"
                >
                <% if(errors.containsKey("username")){ %>
                <span class="msg-error-auth"><%= errors.get("username") %></span>
                <% } %>
            </div>

            <div>
                <label class="block text-white/90 text-sm font-medium mb-2">Mật khẩu *</label>
                    <input
                            type="password"
                            name="password"
                            id="password"
                            placeholder="••••••••"
                            class="w-full px-4 py-3 bg-white/10 text-white rounded-lg placeholder-white/60 focus:outline-none focus:ring-2 focus:border-transparent transition-all duration-200
                            <%= errors.containsKey("password") ? " border-red-500 ring-red-500 focus:ring-red-500" : " border-gray-300" %>"
                    >
                <% if(errors.containsKey("password")){ %>
                    <span class="msg-error-auth"><%= errors.get("password") %></span>
                <% } %>
            </div>

            <div class="flex items-center justify-between">
                <label class="flex items-center">
                    <input type="checkbox" class="w-4 h-4 text-indigo-600 bg-white/10 border-white/20 rounded focus:ring-white/50">
                    <span class="ml-2 text-sm text-white/80">Ghi nhớ đăng nhập</span>
                </label>
                <a href="#" class="text-sm text-white/80 hover:text-white transition-colors">Quên mật khẩu?</a>
            </div>

            <button type="submit"
                    class="w-full bg-white text-indigo-600 py-3 px-4 rounded-lg font-semibold hover:bg-white/90 focus:outline-none focus:ring-2 focus:ring-white/50 transform hover:scale-[1.02] transition-all duration-200 shadow-lg">
                Đăng nhập
            </button>
        </form>

        <div class="mt-6 text-center">
            <button type="button"
                    onclick="window.location.href='${pageContext.request.contextPath}/register'"
                    class="text-white font-semibold hover:underline">
                Đăng ký ngay
            </button>
        </div>

        <div class="mt-6">
            <div class="relative">
                <div class="absolute inset-0 flex items-center">
                    <div class="w-full border-t border-white/20"></div>
                </div>
                <div class="relative flex justify-center text-sm">
                    <span class="px-2 bg-transparent text-white/80">Hoặc đăng nhập với</span>
                </div>
            </div>

            <div class="mt-4 grid grid-cols-2 gap-3">
                <button class="flex items-center justify-center px-4 py-2 bg-white/10 border border-white/20 rounded-lg hover:bg-white/20 transition-colors">
                    <svg class="w-5 h-5 text-white mr-2" viewBox="0 0 24 24">
                        <path fill="currentColor" d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z"/>
                        <path fill="currentColor" d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z"/>
                        <path fill="currentColor" d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l2.85-2.22.81-.62z"/>
                        <path fill="currentColor" d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z"/>
                    </svg>
                    Google
                </button>
                <button class="flex items-center justify-center px-4 py-2 bg-white/10 border border-white/20 rounded-lg hover:bg-white/20 transition-colors">
                    <svg class="w-5 h-5 text-white mr-2" fill="currentColor" viewBox="0 0 24 24">
                        <path d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.47h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.47h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z"/>
                    </svg>
                    Facebook
                </button>
            </div>
        </div>
    </div>
</div>

<script>
    feather.replace();
</script>
</body>
</html>
