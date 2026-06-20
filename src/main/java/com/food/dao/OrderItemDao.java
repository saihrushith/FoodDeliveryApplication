package com.food.dao;

import com.food.model.OrderItem;
import java.util.List;

public interface OrderItemDao {
    void addOrderItem(OrderItem orderItem);
    OrderItem getOrderItem(int orderItemId);
    List<OrderItem> getOrderItemsByOrder(int orderId);
    void updateOrderItem(OrderItem orderItem);
    void deleteOrderItem(int orderItemId);
}
