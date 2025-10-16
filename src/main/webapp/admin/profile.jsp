<%--
  Created by IntelliJ IDEA.
  User: nguyenminhkhue
  Date: 14/10/25
  Time: 14:58
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!-- Include Header -->
<jsp:include page="/views/header.jsp">
    <jsp:param name="pageTitle" value="Trang chủ | ArtVault"/>
</jsp:include>

<%
    com.example.demo3.entity.Account account = (com.example.demo3.entity.Account) request.getAttribute("account");
%>

<!-- Profile Section -->
<div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
    <!-- Profile Header -->
    <div class="bg-gray-800/50 backdrop-blur-md rounded-2xl p-8 mb-8 border border-gray-700">
        <div class="flex flex-col md:flex-row items-center md:items-start space-y-6 md:space-y-0 md:space-x-8">
            <!-- Avatar -->
            <div class="relative">
                <div class="w-32 h-32 bg-gradient-to-r from-primary-400 to-secondary-400 rounded-full flex items-center justify-center">
                    <i data-feather="user" class="w-16 h-16 text-white"></i>
                </div>
                <button class="absolute bottom-0 right-0 bg-primary-500 hover:bg-primary-600 text-white p-2 rounded-full transition-colors">
                    <i data-feather="camera" class="w-4 h-4"></i>
                </button>
            </div>

            <!-- Profile Info -->
            <div class="flex-1 text-center md:text-left">
                <h1 class="text-3xl font-bold text-white mb-2"><c:out value="${account.username}"/></h1>
                <p class="text-gray-400 mb-4">@<c:out value="${account.username}"/></p>
                <p class="text-gray-300 mb-6 max-w-2xl">
                    Nghệ sĩ NFT đam mê với nghệ thuật kỹ thuật số và blockchain. Sáng tạo những tác phẩm độc đáo mang đậm dấu ấn cá nhân.
                </p>

                <div class="flex flex-wrap gap-4 justify-center md:justify-start">
                    <div class="text-center">
                        <div class="text-2xl font-bold text-white">24</div>
                        <div class="text-gray-400 text-sm">Tác phẩm</div>
                    </div>
                    <div class="text-center">
                        <div class="text-2xl font-bold text-white">156</div>
                        <div class="text-gray-400 text-sm">Người theo dõi</div>
                    </div>
                    <div class="text-center">
                        <div class="text-2xl font-bold text-white">89</div>
                        <div class="text-gray-400 text-sm">Đang theo dõi</div>
                    </div>
                    <div class="text-center">
                        <div class="text-2xl font-bold text-white">5.2 ETH</div>
                        <div class="text-gray-400 text-sm">Tổng giá trị</div>
                    </div>
                </div>
            </div>

            <!-- Action Buttons -->
            <div class="flex flex-col space-y-3">
                <button class="bg-primary-500 hover:bg-primary-600 text-white px-6 py-3 rounded-lg font-semibold transition-colors">
                    Chỉnh sửa hồ sơ
                </button>
                <button class="border-2 border-secondary-400 text-secondary-400 hover:bg-secondary-400 hover:text-white px-6 py-3 rounded-lg font-semibold transition-colors">
                    Chia sẻ hồ sơ
                </button>
            </div>
        </div>
    </div>

    <!-- Profile Tabs -->
    <div class="border-b border-gray-700 mb-8">
        <div class="flex space-x-8">
            <button class="border-b-2 border-primary-400 text-white pb-4 px-2 font-semibold">Bộ sưu tập</button>
            <button class="text-gray-400 hover:text-white pb-4 px-2 font-semibold transition-colors">Đã tạo</button>
            <button class="text-gray-400 hover:text-white pb-4 px-2 font-semibold transition-colors">Đã mua</button>
            <button class="text-gray-400 hover:text-white pb-4 px-2 font-semibold transition-colors">Đang bán</button>
            <button class="text-gray-400 hover:text-white pb-4 px-2 font-semibold transition-colors">Yêu thích</button>
        </div>
    </div>

    <!-- NFT Grid -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
        <!-- NFT Item 1 -->
        <div class="bg-gray-700/50 rounded-2xl p-6 backdrop-blur-sm border border-gray-600 hover:border-primary-400 transition-all duration-300 transform hover:-translate-y-2">
            <div class="relative overflow-hidden rounded-xl mb-4">
                <img src="http://static.photos/abstract/640x360/1" alt="Abstract Art" class="w-full h-48 object-cover transition-transform duration-300 hover:scale-110">
                <div class="absolute top-4 right-4 bg-primary-500 text-white px-3 py-1 rounded-full text-sm font-semibold">
                    0.5 ETH
                </div>
            </div>
            <h3 class="text-white text-xl font-semibold mb-2">Digital Dreams</h3>
            <p class="text-gray-400 mb-4">Bộ sưu tập nghệ thuật trừu tượng kỹ thuật số</p>
            <div class="flex justify-between items-center">
                <div class="flex items-center text-gray-300">
                    <i data-feather="heart" class="w-4 h-4 mr-1 text-red-400"></i>
                    <span>24</span>
                </div>
                <div class="text-primary-400 font-semibold">Đang bán</div>
            </div>
        </div>

        <!-- NFT Item 2 -->
        <div class="bg-gray-700/50 rounded-2xl p-6 backdrop-blur-sm border border-gray-600 hover:border-secondary-400 transition-all duration-300 transform hover:-translate-y-2">
            <div class="relative overflow-hidden rounded-xl mb-4">
                <img src="http://static.photos/minimal/640x360/2" alt="Minimal Art" class="w-full h-48 object-cover transition-transform duration-300 hover:scale-110">
                <div class="absolute top-4 right-4 bg-secondary-500 text-white px-3 py-1 rounded-full text-sm font-semibold">
                    1.2 ETH
                </div>
            </div>
            <h3 class="text-white text-xl font-semibold mb-2">Minimal Universe</h3>
            <p class="text-gray-400 mb-4">Vẻ đẹp trong sự đơn giản và tinh tế</p>
            <div class="flex justify-between items-center">
                <div class="flex items-center text-gray-300">
                    <i data-feather="heart" class="w-4 h-4 mr-1 text-red-400"></i>
                    <span>42</span>
                </div>
                <div class="text-green-400 font-semibold">Đã bán</div>
            </div>
        </div>

        <!-- NFT Item 3 -->
        <div class="bg-gray-700/50 rounded-2xl p-6 backdrop-blur-sm border border-gray-600 hover:border-primary-400 transition-all duration-300 transform hover:-translate-y-2">
            <div class="relative overflow-hidden rounded-xl mb-4">
                <img src="http://static.photos/technology/640x360/3" alt="Tech Art" class="w-full h-48 object-cover transition-transform duration-300 hover:scale-110">
                <div class="absolute top-4 right-4 bg-primary-500 text-white px-3 py-1 rounded-full text-sm font-semibold">
                    0.8 ETH
                </div>
            </div>
            <h3 class="text-white text-xl font-semibold mb-2">Cyber Renaissance</h3>
            <p class="text-gray-400 mb-4">Nghệ thuật thời đại kỹ thuật số mới</p>
            <div class="flex justify-between items-center">
                <div class="flex items-center text-gray-300">
                    <i data-feather="heart" class="w-4 h-4 mr-1 text-red-400"></i>
                    <span>18</span>
                </div>
                <div class="text-yellow-400 font-semibold">Đang đấu giá</div>
            </div>
        </div>
    </div>
</div>

<script>
    feather.replace();
</script>

<!-- Include Footer -->
<jsp:include page="/views/footer.jsp"/>