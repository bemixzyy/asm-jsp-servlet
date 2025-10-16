package com.example.demo3.entity;

import java.util.Calendar;
import java.util.Date;
import com.example.demo3.entity.helper.ProductEnum;
import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString

public class Product {
    private long id;
    private String name;
    private String description;
    private String content;
    private double price;
    private String thumbnail;
    private Date updatedAt;
    private Date deletedAt;
    private ProductEnum status;
    private long categoryId;
    private String creator;

    public Product() {
        this.id = Calendar.getInstance().getTimeInMillis();
    }
}
