<%--
  Created by IntelliJ IDEA.
  User: nguyenminhkhue
  Date: 27/9/25
  Time: 20:05
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="vi">
<head>
    <title>Edit Product</title>
    <meta charset="UTF-8">

    <!-- CKEditor -->
    <script src="https://cdn.ckeditor.com/ckeditor5/41.1.0/classic/ckeditor.js"></script>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/page/form.css">
</head>
<body>
<jsp:include page="/views/header.jsp">
    <jsp:param name="pageTitle" value="Trang chủ | ArtVault"/>
</jsp:include>

<main class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
    <div class="flex items-center justify-between mb-8">
        <div>
            <h1 class="text-3xl font-bold text-white mb-2">Chỉnh sửa sản phẩm</h1>
            <p class="text-gray-400">Cập nhật thông tin sản phẩm NFT</p>
        </div>
        <a href="list.jsp" class="text-gray-300 hover:text-white transition-colors">
            <i data-feather="arrow-left" class="w-4 h-4 mr-2 inline"></i>
            Quay lại
        </a>
    </div>

    <div class="bg-gray-800/50 backdrop-blur-md rounded-2xl p-8 border border-gray-700">
        <form id="productForm" action="${pageContext.request.contextPath}/admin/product/edit" method="POST">
        <input type="hidden" name="id" value="${product.id}">

            <div class="form-group">
                <label for="productName" class="block text-gray-300 text-sm font-medium mb-2">Tên Sản Phẩm *</label>
                <input type="text" id="productName" name="name" class="form-control"
                       placeholder="Nhập tên sản phẩm..." value="${product.name}">
                <div class="msg-error" id="error-productName"></div>
            </div>

            <div class="form-group">
                <label for="shortDescription" class="block text-gray-300 text-sm font-medium mb-2">Mô Tả Ngắn</label>
                <textarea id="shortDescription" name="description" class="form-control"
                          placeholder="Mô tả ngắn gọn về sản phẩm..." rows="3" >${product.description}</textarea>
            </div>

            <div class="form-group">
                <label for="content" class="block text-gray-300 text-sm font-medium mb-2">Nội Dung Chi Tiết</label>
                <textarea id="content" name="content" class="form-control">${product.content}</textarea>
            </div>

            <div class="form-group">
                <label for="price" class="block text-gray-300 text-sm font-medium mb-2">Giá Sản Phẩm *</label>
                <div class="price-input">
                    <input type="number" id="price" name="price" class="form-control"
                           placeholder="0" min="0" step="1000" value="${product.price}">
                    <div class="msg-error" id="error-price"></div>
                </div>
            </div>

            <div class="form-group">
                <label for="productImage" class="block text-gray-300 text-sm font-medium mb-2">Ảnh Sản Phẩm *</label>
                <div class="file-input-wrapper">
                    <!-- hidden input giữ giá trị Cloudinary URL -->
                    <input type="hidden" name="thumbnail" id="product-thumbnail" value="${product.thumbnail}">

                    <!-- Nút upload Cloudinary -->
                    <button type="button" id="upload_widget" class="cloudinary-button file-input">
                        📷 Chọn ảnh sản phẩm
                        <br>
                        <small>Định dạng: JPG, PNG, GIF... (Tối đa 5MB)</small>
                    </button>
                    <img src="" alt="" id="image-preview">
                </div>
                <div class="msg-error" id="error-thumbnail"></div>
            </div>

            <div class="btn-group">
                <button type="submit" class="btn btn-primary">
                    Cập nhật sản phẩm
                </button>
                <button type="button" class="btn btn-secondary" onclick="resetForm()">
                    Làm Mới
                </button>
            </div>
        </form>
    </div>
</main>

<!-- CKEditor init -->
<script>
    ClassicEditor
        .create(document.querySelector('#content'))
        .catch(error => {
            console.error(error);
        });
</script>

<script src="https://upload-widget.cloudinary.com/latest/global/all.js" type="text/javascript"></script>
<script type="text/javascript">
    var myWidget = cloudinary.createUploadWidget({
            cloudName: 'bemixzyy',
            uploadPreset: 'ml_default'}, (error, result) => {
            if (!error && result && result.event === "success") {
                console.log('Done! Here is the image info: ', result.info.secure_url);
                document.getElementById("product-thumbnail").value = result.info.secure_url;
                document.getElementById("image-preview").src = result.info.secure_url;
                document.getElementById("image-preview").style.display = "block";
            }
        }
    )

    document.getElementById("upload_widget").addEventListener("click", function(){
        myWidget.open();
    }, false);
</script>

<script>
    const form = document.getElementById("productForm");

    function setError(id, msg) {
        const input = document.getElementById(id);
        const errorMsg = document.getElementById("error-" + id);
        if (input) input.classList.add("error");
        if (errorMsg) {
            errorMsg.textContent = msg;
            errorMsg.style.display = "block";
        }
    }

    function clearError(id) {
        const input = document.getElementById(id);
        const errorMsg = document.getElementById("error-" + id);
        if (input) input.classList.remove("error");
        if (errorMsg) {
            errorMsg.textContent = "";
            errorMsg.style.display = "none";
        }
    }

    form.addEventListener("submit", function (e) {
        let valid = true;

        const name = document.getElementById("productName").value.trim();
        const price = document.getElementById("price").value.trim();
        const thumbnail = document.getElementById("product-thumbnail").value;

        // clear tất cả lỗi cũ
        ["productName", "price", "thumbnail"].forEach(clearError);

        if (name.length < 5) {
            valid = false;
            setError("productName", "Tên sản phẩm phải có ít nhất 5 ký tự.");
        }

        if (price === "" || isNaN(price) || Number(price) < 0) {
            valid = false;
            setError("price", "Bạn cần nhập giá bán sản phẩm.");
        }

        if (thumbnail === "") {
            valid = false;
            setError("thumbnail", "Bạn cần tải lên ít nhất một ảnh sản phẩm.");
        }

        if (!valid) {
            e.preventDefault(); // chặn submit
        }
    });

    function resetForm() {
        form.reset();
        document.getElementById("image-preview").style.display = "none";
        document.getElementById("product-thumbnail").value = "";
        ["productName", "price", "thumbnail"].forEach(clearError);
    }
</script>
</body>
</html>