package com.food.dao;

import com.food.model.Menu;
import java.util.List;

public interface MenuDao {
    void addMenu(Menu menu);
    Menu getMenu(int menuId);
    List<Menu> getAllMenusByRestaurant(int restaurantId);
    List<Menu> searchMenusByKeyword(String keyword);
    void updateMenu(Menu menu);
    void deleteMenu(int menuId);
}
