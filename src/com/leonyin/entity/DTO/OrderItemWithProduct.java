package com.leonyin.entity.DTO;

import com.leonyin.entity.OrderItem;

public class OrderItemWithProduct extends OrderItem {
    private String productName;
    private String productImage;

    // Getters and Setters
    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public String getProductImage() {
        return productImage;
    }

    public void setProductImage(String productImage) {
        this.productImage = productImage;
    }
}
