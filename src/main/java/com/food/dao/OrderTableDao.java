package com.food.dao;

import com.food.model.OrderTable;
import java.util.List;

public interface OrderTableDao {
    int addOrder(OrderTable order);
    OrderTable getOrder(int orderId);
    List<OrderTable> getOrdersByUser(int userId);
    List<OrderTable> getOrdersByRestaurant(int restaurantId);
    void updateOrderStatus(int orderId, String status);
    void updateOrder(OrderTable order);
    void deleteOrder(int orderId);
}
