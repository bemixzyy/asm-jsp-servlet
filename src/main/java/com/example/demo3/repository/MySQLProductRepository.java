package com.example.demo3.repository;
import com.example.demo3.entity.Product;
import com.example.demo3.entity.helper.ProductEnum;
import com.example.demo3.helper.MySqlHelper;

import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;
import java.sql.Connection;
import java.sql.SQLException;

public class MySQLProductRepository implements ProductRepository {

    private static final SimpleDateFormat TIMESTAMP_FORMAT = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
    private static final String TABLE_NAME = "products";

    @Override
    public Product save(Product product) {
        String sql = "INSERT INTO " + TABLE_NAME + " (id, name, description, content, thumbnail, price, status, creator) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection connection = MySqlHelper.getConnection()) {
            PreparedStatement preparedStatement = connection.prepareStatement(sql);
            preparedStatement.setLong(1, product.getId());
            preparedStatement.setString(2, product.getName());
            preparedStatement.setString(3, product.getDescription());
            preparedStatement.setString(4, product.getContent());
            preparedStatement.setString(5, product.getThumbnail());
            preparedStatement.setDouble(6, product.getPrice());
            preparedStatement.setInt(7, product.getStatus().getCode());
            preparedStatement.setString(8, product.getCreator());

            int rowsAffected = preparedStatement.executeUpdate();
            if (rowsAffected > 0) {
                System.out.println("Insert thành công");
            } else {
                System.err.println("Insert thất bại");
            }

        } catch (SQLException e) {
            System.err.println("Lỗi khi insert account: " + e.getMessage());
            e.printStackTrace();
        }

        return product;
    }

    @Override
    public Product update(long id, Product product) {
        String sql = "UPDATE " + TABLE_NAME + " SET name=?, description=?, content=?, thumbnail=?, price=?, status=?, updatedAt=NOW() WHERE id=?";

        try (Connection connection = MySqlHelper.getConnection();
             PreparedStatement stmt = connection.prepareStatement(sql)) {

            stmt.setString(1, product.getName());
            stmt.setString(2, product.getDescription());
            stmt.setString(3, product.getContent());
            stmt.setString(4, product.getThumbnail());
            stmt.setDouble(5, product.getPrice());
            stmt.setInt(6, product.getStatus().getCode());
            stmt.setLong(7, id);

            int rowsAffected = stmt.executeUpdate();
            if (rowsAffected > 0) {
                System.out.println("Cập nhật sản phẩm thành công!");
            } else {
                System.err.println("Không tìm thấy sản phẩm để cập nhật!");
            }

        } catch (SQLException e) {
            System.err.println("Lỗi khi cập nhật sản phẩm: " + e.getMessage());
        }

        return product;
    }

    @Override
    public boolean delete(long id) {
        String sql = "DELETE FROM products WHERE id = ?";
        boolean success = false;

        try (Connection connection = MySqlHelper.getConnection();
             PreparedStatement stmt = connection.prepareStatement(sql)) {

            stmt.setLong(1, id);
            int rowsAffected = stmt.executeUpdate();

            if (rowsAffected > 0) {
                System.out.println("Đã xóa sản phẩm khỏi DB!");
                success = true;
            }

        } catch (SQLException e) {
            System.err.println("Lỗi khi xóa sản phẩm: " + e.getMessage());
        }

        return success;
    }

    @Override
    public Product findById(long id) {
        String sql = "SELECT * FROM " + TABLE_NAME + " WHERE id = ?";
        Product product = null;

        try (Connection connection = MySqlHelper.getConnection();
             PreparedStatement stmt = connection.prepareStatement(sql)) {

            stmt.setLong(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                product = new Product();
                product.setId(rs.getLong("id"));
                product.setName(rs.getString("name"));
                product.setDescription(rs.getString("description"));
                product.setContent(rs.getString("content"));
                product.setThumbnail(rs.getString("thumbnail"));
                product.setPrice(rs.getDouble("price"));
                product.setStatus(ProductEnum.fromCode(rs.getInt("status")));
                product.setCreator(rs.getString("creator"));
            }

        } catch (SQLException e) {
            System.err.println("Lỗi khi tìm sản phẩm theo ID: " + e.getMessage());
        }

        return product;
    }

    @Override
    public List<Product> findAll() {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE deletedAt IS NULL";

        try (Connection connection = MySqlHelper.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet rs = statement.executeQuery()) {

            while (rs.next()) {
                Product product = new Product();
                product.setId(rs.getLong("id"));
                product.setName(rs.getString("name"));
                product.setDescription(rs.getString("description"));
                product.setContent(rs.getString("content"));
                product.setPrice(rs.getDouble("price"));
                product.setThumbnail(rs.getString("thumbnail"));
                product.setStatus(ProductEnum.fromCode(rs.getInt("status")));
                product.setUpdatedAt(rs.getTimestamp("updatedAt"));
                product.setDeletedAt(rs.getTimestamp("deletedAt"));
                products.add(product);
            }

        } catch (SQLException e) {
            System.err.println("Lỗi khi lấy danh sách sản phẩm: " + e.getMessage());
        }

        return products;
    }

    // Tìm kiếm và lọc theo keyword + status
    public List<Product> searchProducts(String keyword, String status) {
        List<Product> products = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM " + TABLE_NAME + " WHERE deletedAt IS NULL");

        // Xây dựng điều kiện động
        if (keyword != null && !keyword.isEmpty()) {
            sql.append(" AND name LIKE ?");
        }
        if (status != null && !status.isEmpty()) {
            sql.append(" AND status = ?");
        }

        try (Connection connection = MySqlHelper.getConnection();
             PreparedStatement stmt = connection.prepareStatement(sql.toString())) {

            int index = 1;
            if (keyword != null && !keyword.isEmpty()) {
                stmt.setString(index++, "%" + keyword + "%");
            }
            if (status != null && !status.isEmpty()) {
                // Giả sử status từ frontend là "SELLING", "SOLD"...
                ProductEnum enumStatus = ProductEnum.valueOf(status.toUpperCase());
                stmt.setInt(index++, enumStatus.getCode());
            }

            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getLong("id"));
                p.setName(rs.getString("name"));
                p.setDescription(rs.getString("description"));
                p.setContent(rs.getString("content"));
                p.setPrice(rs.getDouble("price"));
                p.setThumbnail(rs.getString("thumbnail"));
                p.setStatus(ProductEnum.fromCode(rs.getInt("status")));
                products.add(p);
            }

        } catch (SQLException e) {
            System.err.println("Lỗi khi tìm kiếm sản phẩm: " + e.getMessage());
        }

        return products;
    }

    // Lấy danh sách trạng thái từ Enum (dùng để render <option>)
    public List<String> getAllStatuses() {
        List<String> statuses = new ArrayList<>();
        for (ProductEnum e : ProductEnum.values()) {
            statuses.add(e.name()); // Ví dụ: SELLING, SOLD, AUCTION
        }
        return statuses;
    }

    // (Tuỳ chọn) Nếu có danh mục trong DB
    public List<String> getAllCategories() {
        List<String> categories = new ArrayList<>();
        String sql = "SELECT DISTINCT category FROM " + TABLE_NAME + " WHERE deletedAt IS NULL";
        try (Connection conn = MySqlHelper.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                categories.add(rs.getString("category"));
            }
        } catch (SQLException e) {
            System.err.println("Lỗi khi lấy danh mục: " + e.getMessage());
        }
        return categories;
    }
}
