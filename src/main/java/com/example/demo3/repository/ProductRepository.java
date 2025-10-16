package com.example.demo3.repository;

import com.example.demo3.entity.Product;

import java.util.List;

public interface ProductRepository {
    Product save(Product product);
    Product update(long id, Product product);
    boolean delete(long id);
    Product findById(long id);
    List<Product> findAll();
}
