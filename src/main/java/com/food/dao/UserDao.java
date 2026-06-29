package com.food.dao;

import com.food.model.User;

public interface UserDao {
    int addUser(User user);
    User getUserById(int userId);
    User getUserByUsername(String username);
    User getUserByEmail(String email);
    boolean updateProfileImage(int userId, String profileImageUrl);
}
