<%--
  Created by IntelliJ IDEA.
  User: nguyenminhkhue
  Date: 14/10/25
  Time: 14:17
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        <jsp:expression>
            request.getAttribute("title") != null ? request.getAttribute("title") : "ArtVault"
        </jsp:expression>
    </title>

    <!-- Favicon -->
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/static/favicon.ico">

    <!-- TailwindCSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Tailwind Custom Config (tách riêng file JS) -->
    <script src="${pageContext.request.contextPath}/static/tailwind-config.js"></script>

    <!-- Feather Icons -->
    <script src="https://unpkg.com/feather-icons"></script>

    <!-- Global CSS (nếu có) -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
</head>

<body class="bg-gradient-to-br from-gray-900 to-gray-800 min-h-screen">

<!-- ===== Navigation ===== -->
<nav class="bg-gray-800/80 backdrop-blur-md border-b border-gray-700 sticky top-0 z-50">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center h-16">
            <div class="flex items-center">
                <i data-feather="layers" class="text-primary-400 w-8 h-8 mr-3"></i>
                <span class="text-white text-xl font-bold">ArtVault</span>
            </div>

            <div class="hidden md:flex items-center space-x-4">
                <!-- Search Bar -->
                <div class="relative">
                    <input type="text" placeholder="Tìm kiếm NFT, nghệ sĩ..."
                           class="bg-gray-700/50 border border-gray-600 text-white px-4 py-2 pl-10 rounded-lg w-64 focus:outline-none focus:border-primary-400 transition-colors">
                    <i data-feather="search" class="absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400 w-4 h-4"></i>
                </div>
                <a href="/admin/product/list" class="text-gray-300 hover:text-white transition-colors">Quản Lý Sản Phẩm</a>
                <a href="#" class="text-gray-300 hover:text-white transition-colors">Bộ Sưu Tập</a>
                <a href="#" class="text-gray-300 hover:text-white transition-colors">Nghệ Sĩ</a>
                <a href="#" class="text-gray-300 hover:text-white transition-colors">Thị Trường</a>
                <a href="#" class="text-gray-300 hover:text-white transition-colors">Về Chúng Tôi</a>
            </div>

            <div class="flex items-center space-x-4">
                <!-- User Profile Dropdown -->
                <div class="relative group">
                    <button class="flex items-center space-x-2 text-gray-300 hover:text-white transition-colors">
                        <div class="w-8 h-8 bg-gradient-to-r from-primary-400 to-secondary-400 rounded-full flex items-center justify-center">
                            <i data-feather="user" class="w-4 h-4 text-white"></i>
                        </div>
                        <span class="hidden md:block">Tài khoản</span>
                        <i data-feather="chevron-down" class="w-4 h-4"></i>
                    </button>

                    <!-- Dropdown Menu -->
                    <div class="absolute right-0 mt-2 w-48 bg-gray-800 border border-gray-700 rounded-lg shadow-lg opacity-0 invisible group-hover:opacity-100 group-hover:visible transition-all duration-300 z-50">
                        <div class="py-2">
                            <a href="/auth/login-register/login.jsp" class="block px-4 py-2 text-gray-300 hover:bg-gray-700 hover:text-white transition-colors">
                                <i data-feather="log-in" class="w-4 h-4 mr-2 inline"></i>
                                Đăng nhập
                            </a>
                            <a href="/auth/login-register/register.jsp" class="block px-4 py-2 text-gray-300 hover:bg-gray-700 hover:text-white transition-colors">
                                <i data-feather="user-plus" class="w-4 h-4 mr-2 inline"></i>
                                Đăng ký
                            </a>

                            <hr class="border-gray-700 my-1">
                            <a href="/admin/profile.jsp" class="block px-4 py-2 text-gray-300 hover:bg-gray-700 hover:text-white transition-colors">
                                <i data-feather="user" class="w-4 h-4 mr-2 inline"></i>
                                Hồ sơ
                            </a>
                            <a href="#" class="block px-4 py-2 text-gray-300 hover:bg-gray-700 hover:text-white transition-colors">
                                <i data-feather="settings" class="w-4 h-4 mr-2 inline"></i>
                                Cài đặt
                            </a>
                        </div>
                    </div>
                </div>

                <button class="bg-primary-500 hover:bg-primary-600 text-white px-4 py-2 rounded-lg transition-colors">
                    Kết Nối Ví
                </button>
                <button class="md:hidden text-gray-300">
                    <i data-feather="menu"></i>
                </button>
            </div>
        </div>
    </div>
</nav>