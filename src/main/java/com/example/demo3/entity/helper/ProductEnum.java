package com.example.demo3.entity.helper;

public enum ProductEnum {
    ACTIVE(1),
    INACTIVE(0),
    DELETED(-1);

    private final int code;

    ProductEnum(int code) {
        this.code = code;
    }

    public int getCode() {
        return code;
    }

    // Chuyển từ code (int trong DB) sang enum
    public static ProductEnum fromCode(int code) {
        for (ProductEnum status : ProductEnum.values()) {
            if (status.code == code) {
                return status;
            }
        }
        // nếu code trong DB không khớp thì trả mặc định là INACTIVE
        return INACTIVE;
    }
}
