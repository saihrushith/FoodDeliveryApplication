package com.food.dao.implementation;

import com.food.dao.AdminUserDao;
import com.food.model.AdminUser;
import com.food.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AdminUserDaoImpl implements AdminUserDao {

    @Override
    public void addAdmin(AdminUser adminUser) {
        String query = "INSERT INTO AdminUser (Username, Password, Email) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, adminUser.getUsername());
            pstmt.setString(2, adminUser.getPassword());
            pstmt.setString(3, adminUser.getEmail());
            pstmt.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public AdminUser authenticate(String username, String password) {
        String query = "SELECT * FROM AdminUser WHERE Username = ? AND Password = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return new AdminUser(
                        rs.getInt("AdminID"),
                        rs.getString("Username"),
                        rs.getString("Password"),
                        rs.getString("Email"),
                        rs.getTimestamp("CreatedAt")
                );
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
