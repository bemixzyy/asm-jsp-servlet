<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!-- Include Header -->
<jsp:include page="views/header.jsp">
    <jsp:param name="pageTitle" value="Trang chủ | ArtVault"/>
</jsp:include>

<!-- Hero Section -->
<div id="vanta-bg" class="relative min-h-[70vh] flex items-center justify-center">
    <div class="absolute inset-0 bg-black/50"></div>
    <div class="relative z-10 text-center text-white max-w-4xl mx-auto px-4">
        <h1 class="text-5xl md:text-7xl font-bold mb-6 bg-gradient-to-r from-primary-400 to-secondary-400 bg-clip-text text-transparent">
            ArtVault Gallery
        </h1>
        <p class="text-xl md:text-2xl mb-8 text-gray-200">
            Khám phá và quản lý bộ sưu tập NFT nghệ thuật độc đáo của bạn trong không gian số hoàn hảo
        </p>
        <div class="flex flex-col sm:flex-row gap-4 justify-center">
            <button class="bg-primary-500 hover:bg-primary-600 text-white px-8 py-4 rounded-xl text-lg font-semibold transition-all transform hover:scale-105">
                Khám Phá Ngay
            </button>
            <button class="border-2 border-secondary-400 text-secondary-400 hover:bg-secondary-400 hover:text-white px-8 py-4 rounded-xl text-lg font-semibold transition-all">
                Tạo Bộ Sưu Tập
            </button>
        </div>
    </div>
</div>

<!-- Featured Collections -->
<section class="py-20 bg-gray-800/50">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-center mb-16">
            <h2 class="text-4xl font-bold text-white mb-4">Bộ Sưu Tập Nổi Bật</h2>
            <p class="text-gray-400 text-lg">Những tác phẩm nghệ thuật số độc đáo đang chờ bạn khám phá</p>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
            <!-- Item 1 -->
            <div class="bg-gray-700/50 rounded-2xl p-6 border border-gray-600 hover:border-primary-400 transition-all transform hover:-translate-y-2">
                <img src="http://static.photos/abstract/640x360/1" alt="Abstract Art" class="rounded-xl mb-4 w-full h-48 object-cover">
                <h3 class="text-white text-xl font-semibold mb-2">Digital Dreams</h3>
                <p class="text-gray-400 mb-4">Bộ sưu tập nghệ thuật trừu tượng kỹ thuật số</p>
                <div class="flex justify-between items-center text-gray-300">
                    <span>@artist01</span>
                    <i data-feather="heart" class="text-primary-400"></i>
                </div>
            </div>

            <!-- Item 2 -->
            <div class="bg-gray-700/50 rounded-2xl p-6 border border-gray-600 hover:border-secondary-400 transition-all transform hover:-translate-y-2">
                <img src="http://static.photos/minimal/640x360/2" alt="Minimal Art" class="rounded-xl mb-4 w-full h-48 object-cover">
                <h3 class="text-white text-xl font-semibold mb-2">Minimal Universe</h3>
                <p class="text-gray-400 mb-4">Vẻ đẹp trong sự đơn giản và tinh tế</p>
                <div class="flex justify-between items-center text-gray-300">
                    <span>@artist02</span>
                    <i data-feather="heart" class="text-secondary-400"></i>
                </div>
            </div>

            <!-- Item 3 -->
            <div class="bg-gray-700/50 rounded-2xl p-6 border border-gray-600 hover:border-primary-400 transition-all transform hover:-translate-y-2">
                <img src="http://static.photos/technology/640x360/3" alt="Tech Art" class="rounded-xl mb-4 w-full h-48 object-cover">
                <h3 class="text-white text-xl font-semibold mb-2">Cyber Renaissance</h3>
                <p class="text-gray-400 mb-4">Nghệ thuật thời đại kỹ thuật số mới</p>
                <div class="flex justify-between items-center text-gray-300">
                    <span>@artist03</span>
                    <i data-feather="heart" class="text-primary-400"></i>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Statistics -->
<section class="py-20 bg-gradient-to-r from-primary-900/20 to-secondary-900/20">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid grid-cols-2 md:grid-cols-4 gap-8 text-center">
            <div>
                <div class="text-4xl font-bold text-white mb-2">10K+</div>
                <div class="text-gray-300">Tác Phẩm Nghệ Thuật</div>
            </div>
            <div>
                <div class="text-4xl font-bold text-white mb-2">2.5K+</div>
                <div class="text-gray-300">Nghệ Sĩ</div>
            </div>
            <div>
                <div class="text-4xl font-bold text-white mb-2">15M+</div>
                <div class="text-gray-300">Giao Dịch</div>
            </div>
            <div>
                <div class="text-4xl font-bold text-white mb-2">500+</div>
                <div class="text-gray-300">Bộ Sưu Tập</div>
            </div>
        </div>
    </div>
</section>

<!-- Include Footer -->
<jsp:include page="views/footer.jsp"/>

<script>
    // Initialize Vanta.js background
    VANTA.GLOBE({
        el: "#vanta-bg",
        mouseControls: true,
        touchControls: true,
        gyroControls: false,
        minHeight: 200.00,
        minWidth: 200.00,
        scale: 1.00,
        scaleMobile: 1.00,
        color: '#ef4444',
        color2: '#0ea5e9',
        backgroundColor: 0x0
    });
    feather.replace();
</script>