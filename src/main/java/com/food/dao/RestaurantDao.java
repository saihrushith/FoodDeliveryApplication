package com.food.dao;

import com.food.model.Restaurant;
import java.util.List;

public interface RestaurantDao {
    void addRestaurant(Restaurant restaurant);
    Restaurant getRestaurant(int restaurantId);
    List<Restaurant> getAllRestaurants();
    List<Restaurant> getRestaurantsByAdmin(int adminUserId);
    void updateRestaurant(Restaurant restaurant);
    void deleteRestaurant(int restaurantId);
}
