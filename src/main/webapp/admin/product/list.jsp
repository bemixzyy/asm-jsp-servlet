<%--
  Created by IntelliJ IDEA.
  User: nguyenminhkhue
  Date: 4/10/25
  Time: 12:51
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.demo3.entity.Product" %>
<%@ page import="com.example.demo3.entity.helper.ProductEnum" %>

<html>
<head>
    <title>Danh sách sản phẩm</title>
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/page/list.css">
</head>
<body>
<jsp:include page="/views/header.jsp">
    <jsp:param name="pageTitle" value="Trang chủ | ArtVault"/>
</jsp:include>

<main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
    <div class="flex flex-col md:flex-row justify-between items-start md:items-center mb-8">
        <div>
            <h1 class="text-3xl font-bold text-white mb-2">Quản lý sản phẩm</h1>
            <p class="text-gray-400">Thêm, sửa, xóa và quản lý các sản phẩm NFT của bạn</p>
        </div>
        <a href="form.jsp"
           class="bg-primary-500 hover:bg-primary-600 text-white px-6 py-3 rounded-lg font-semibold transition-colors transform hover:scale-105">
            <i data-feather="plus" class="w-4 h-4 mr-2 inline"></i>
            Thêm sản phẩm mới
        </a>
    </div>

    <!-- Bảng sản phẩm -->
    <div class="bg-gray-800/50 backdrop-blur-md py-4 text-white rounded-2xl border border-gray-700 overflow-hidden">
        <div class="overflow-x-auto">
            <table id="productTable" class="w-full">
                <thead>
                <tr class="bg-gray-700/50">
                    <th class="px-6 py-4 text-center text-gray-300 font-semibold">ID</th>
                    <th class="px-6 py-4 text-center text-gray-300 font-semibold">Tên sản phẩm</th>
                    <th class="px-6 py-4 text-center text-gray-300 font-semibold">Giá</th>
                    <th class="px-6 py-4 text-center text-gray-300 font-semibold">Trạng thái</th>
                    <th class="px-6 py-4 text-center text-gray-300 font-semibold">Ảnh</th>
                    <th class="px-6 py-4 text-center text-gray-300 font-semibold">Thao tác</th>
                </tr>
                </thead>
                <tbody>
                <%
                    List<Product> products = (List<Product>) request.getAttribute("products");
                    if (products != null && !products.isEmpty()) {
                        for (Product p : products) {
                %>
                <tr class="border-b border-gray-700 hover:bg-gray-700/30 transition-colors">
                    <td class="px-6 py-4 text-white"><%= p.getId() %></td>
                    <td class="px-6 py-4 text-white"><%= p.getName() %></td>
                    <td class="px-6 py-4 text-primary-400 font-semibold"><%= p.getPrice() %></td>
                    <td class="px-6 py-4">
                        <%
                            String statusText = "Không xác định";
                            String statusClass = "bg-gray-500/20 text-gray-300";
                            if (p.getStatus() != null) {
                                switch (p.getStatus().toString()) {
                                    case "SELLING": statusText = "Đang bán"; statusClass = "bg-primary-500/20 text-primary-300"; break;
                                    case "SOLD": statusText = "Đã bán"; statusClass = "bg-green-500/20 text-green-300"; break;
                                    case "AUCTION": statusText = "Đấu giá"; statusClass = "bg-yellow-500/20 text-yellow-300"; break;
                                }
                            }
                        %>
                        <span class="inline-block px-3 py-1 rounded-full text-sm font-semibold <%= statusClass %>">
                            <%= statusText %>
                        </span>
                    </td>
                    <td class="px-6 py-4">
                        <img src="<%= p.getThumbnail() %>" alt="thumbnail" class="w-16 h-16 rounded-lg object-cover">
                    </td>
                    <td class="px-6 py-4 flex gap-2">
                        <a href="/admin/product/edit?id=<%= p.getId() %>"
                           class="text-blue-400 hover:underline">Sửa</a>
                        <a href="/admin/product/delete?id=<%= p.getId() %>"
                           class="text-red-400 hover:underline"
                           onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này không?');">Xóa</a>
                    </td>
                </tr>
                <%
                    }
                } else {
                %>
                <tr>
                    <td colspan="6" class="text-center text-gray-400 py-6">Không có sản phẩm nào được tìm thấy.</td>
                </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>
</main>

<script>
    $(document).ready(function() {
        <% if (products != null && !products.isEmpty()) { %>
        $('#productTable').DataTable({
            language: {
                search: "Tìm kiếm:",
                lengthMenu: "Hiển thị _MENU_ dòng",
                info: "Hiển thị _START_ đến _END_ của _TOTAL_ sản phẩm",
                paginate: {
                    previous: "Trước",
                    next: "Sau"
                }
            }
        });
        <% } %>
    });
</script>

</body>
</html>
