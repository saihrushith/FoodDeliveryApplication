package com.food.dao;

import com.food.model.AdminUser;

public interface AdminUserDao {
    void addAdmin(AdminUser adminUser);
    AdminUser authenticate(String username, String password);
}
