<%--
  Created by IntelliJ IDEA.
  User: nguyenminhkhue
  Date: 23/9/25
  Time: 21:19
  To change this template use File | Settings | File Templates.
--%>
<%@ page import="java.util.HashMap" %>
<%@ page import="com.example.demo3.entity.RegisterInformation" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page trimDirectiveWhitespaces="true" %>

<%
    // ngam dịnh request, response, session
//    HashMap<String, String> errors = new HashMap<>();
//    RegisterInformation registerInformation = new RegisterInformation();
//    if(request.getAttribute("errors") != null) {
//        errors = (HashMap<String, String>)request.getAttribute("errors");
//    }
//    if(request.getAttribute("registerInformation") != null) {
//        registerInformation = (RegisterInformation)request.getAttribute("registerInformation");
//    }
    RegisterInformation info = new RegisterInformation();
    HashMap<String, String> errors = new HashMap<>();

    if (request.getAttribute("info") != null) {
        info = (RegisterInformation) request.getAttribute("info");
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
    <title>Form Register</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <title>Register</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap');
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/page/login-register.css">
    <script src="https://unpkg.com/feather-icons"></script>
    <script src="${pageContext.request.contextPath}/static/tailwind-config.js"></script>
</head>
<body class="bg-gradient-to-br from-gray-900 to-gray-800 min-h-screen py-12 px-4">
<div class="max-w-md mx-auto">
    <div class="text-center mb-8">
        <div class="flex items-center justify-center mb-4">
            <i data-feather="layers" class="text-primary-400 w-12 h-12 mr-3"></i>
            <span class="text-white text-3xl font-bold">ArtVault</span>
        </div>
        <h2 class="text-2xl font-bold text-white mb-2">Create Account</h2>
        <p class="text-white/80">Fill in the form to register a new account</p>
    </div>

    <div class="bg-gray-800/50 backdrop-blur-md glass-effect-auth rounded-2xl shadow-xl p-8">
        <div class="text-center mb-8">
            <% if(!errors.isEmpty()){ %>
                <span class="msg-error-auth">* Please check the errors below</span>
            <% } %>
        </div>

        <form action="/register" method="post" class="space-y-6">
            <!-- Username -->
            <div>
                <label class="block text-sm font-medium text-white mb-2">Tên đăng nhập *</label>
                <input type="text" name="username"
                       placeholder="username"
                       value="<%= info.getUsername() != null ? info.getUsername() : "" %>"
                       class="w-full bg-white/10 px-4 py-3 text-white rounded-lg focus:ring-2 focus:ring-white/50 focus:border-transparent transition-all duration-200
                       <%= errors.containsKey("username") ? " border-red-500 ring-red-500 focus:ring-red-500" : " border-gray-300" %>"
                >
                <% if(errors.containsKey("username")){ %>
                <span class="msg-error-auth"><%= errors.get("username") %></span>
                <% } %>
            </div>

<%--            <!-- Email -->--%>
            <div>
                <label class="block text-sm font-medium text-white mb-2">Email *</label>
                <input
                        type="email"
                        name="email"
                        value="<%= info.getEmail() != null ? info.getEmail() : "" %>"
                        placeholder="your@email.com"
                        class="w-full bg-white/10 px-4 py-3 text-white rounded-lg focus:ring-2 focus:ring-white/50 focus:border-transparent transition-all duration-200
                        <%= errors.containsKey("email") ? " border-red-500 ring-red-500 focus:ring-red-500" : " border-gray-300" %>"
                >
                <% if(errors.containsKey("email")){ %>
                <span class="msg-error-auth"><%= errors.get("email") %></span>
                <% } %>
            </div>

            <!-- Password -->
            <div>
                <label class="block text-sm font-medium text-white mb-2">Mật khẩu *</label>
                    <input
                            type="password"
                            name="password"
                            placeholder="••••••••"
                            class="w-full bg-white/10 px-4 py-3 text-white rounded-lg focus:ring-2 focus:ring-white/50 focus:border-transparent transition-all duration-200
                            <%= errors.containsKey("password") ? " border-red-500 ring-red-500 focus:ring-red-500" : " border-gray-300" %>"
                    >
                <% if(errors.containsKey("password")){ %>
                <span class="msg-error-auth"><%= errors.get("password") %></span>
                <% } %>
            </div>

            <!-- Confirm Password -->
            <div>
                <label class="block text-sm font-medium text-white mb-2">Nhập lại mật khẩu *</label>
                    <input
                            type="password"
                            name="confirmPassword"
                            placeholder="••••••••"
                            class="w-full bg-white/10 px-4 py-3 text-white rounded-lg focus:ring-2 focus:ring-white/50 focus:border-transparent transition-all duration-200
                            <%= errors.containsKey("confirmPassword") ? " border-red-500 ring-red-500 focus:ring-red-500" : " border-gray-300" %>"
                    >
                <% if(errors.containsKey("confirmPassword")){ %>
                <span class="msg-error-auth"><%= errors.get("confirmPassword") %></span>
                <% } %>
            </div>

<%--            <!-- Submit -->--%>
            <div class="mt-4 grid grid-cols-2 gap-3">
                <button type="submit"
                        class="flex items-center justify-center py-3 px-4 bg-white text-indigo-600 rounded-lg font-semibold hover:bg-white/90 focus:outline-none focus:ring-2 focus:ring-white/50 transform hover:scale-[1.02] transition-all duration-200 shadow-lg">
                    Đăng ký
                </button>
                <button type="button" onclick="resetForm()"
                        class="flex items-center justify-center py-3 px-4 bg-white text-indigo-600 rounded-lg font-semibold hover:bg-white/90 focus:outline-none focus:ring-2 focus:ring-white/50 transform hover:scale-[1.02] transition-all duration-200 shadow-lg">
                    Làm mới
                </button>
            </div>
        </form>

        <div class="text-center mt-6">
            <p class="text-white/80">Already have an account?
                <a href="/login" class="text-white hover:text-blue-800 font-medium">Login here</a>
            </p>
        </div>
    </div>
</div>
</body>


