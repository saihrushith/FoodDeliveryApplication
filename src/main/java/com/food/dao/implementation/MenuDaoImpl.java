package com.food.dao.implementation;

import com.food.dao.MenuDao;
import com.food.model.Menu;
import com.food.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MenuDaoImpl implements MenuDao {

    @Override
    public void addMenu(Menu menu) {
        String query = "INSERT INTO Menu (RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath, Discount, CreatedAt, UpdatedAt) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, menu.getRestaurantId());
            pstmt.setString(2, menu.getItemName());
            pstmt.setString(3, menu.getDescription());
            pstmt.setDouble(4, menu.getPrice());
            pstmt.setBoolean(5, menu.isAvailable());
            pstmt.setString(6, menu.getCategory());
            pstmt.setString(7, menu.getImagePath());
            pstmt.setInt(8, menu.getDiscount());
            pstmt.setTimestamp(9, new java.sql.Timestamp(menu.getCreatedAt() != null ? menu.getCreatedAt().getTime() : System.currentTimeMillis()));
            pstmt.setTimestamp(10, new java.sql.Timestamp(menu.getUpdatedAt() != null ? menu.getUpdatedAt().getTime() : System.currentTimeMillis()));
            pstmt.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Menu getMenu(int menuId) {
        String query = "SELECT * FROM Menu WHERE MenuID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, menuId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return new Menu(
                        rs.getInt("MenuID"),
                        rs.getInt("RestaurantID"),
                        rs.getString("ItemName"),
                        rs.getString("Description"),
                        rs.getDouble("Price"),
                        rs.getBoolean("IsAvailable"),
                        rs.getString("Category"),
                        rs.getString("ImagePath"),
                        rs.getInt("Discount"),
                        rs.getTimestamp("CreatedAt"),
                        rs.getTimestamp("UpdatedAt"),
                        rs.getTimestamp("DeletedAt")
                );
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public List<Menu> getAllMenusByRestaurant(int restaurantId) {
        List<Menu> menus = new ArrayList<>();
        String query = "SELECT * FROM Menu WHERE RestaurantID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, restaurantId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                menus.add(new Menu(
                        rs.getInt("MenuID"),
                        rs.getInt("RestaurantID"),
                        rs.getString("ItemName"),
                        rs.getString("Description"),
                        rs.getDouble("Price"),
                        rs.getBoolean("IsAvailable"),
                        rs.getString("Category"),
                        rs.getString("ImagePath"),
                        rs.getInt("Discount"),
                        rs.getTimestamp("CreatedAt"),
                        rs.getTimestamp("UpdatedAt"),
                        rs.getTimestamp("DeletedAt")
                ));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return menus;
    }
    @Override
    public List<Menu> searchMenusByKeyword(String keyword) {
        List<Menu> menus = new ArrayList<>();
        String query = "SELECT m.*, r.Name AS RestaurantName FROM Menu m JOIN Restaurant r ON m.RestaurantID = r.RestaurantID WHERE m.ItemName LIKE ? OR m.Category LIKE ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            String searchPattern = "%" + keyword + "%";
            pstmt.setString(1, searchPattern);
            pstmt.setString(2, searchPattern);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Menu menu = new Menu(
                        rs.getInt("MenuID"),
                        rs.getInt("RestaurantID"),
                        rs.getString("ItemName"),
                        rs.getString("Description"),
                        rs.getDouble("Price"),
                        rs.getBoolean("IsAvailable"),
                        rs.getString("Category"),
                        rs.getString("ImagePath"),
                        rs.getInt("Discount"),
                        rs.getTimestamp("CreatedAt"),
                        rs.getTimestamp("UpdatedAt"),
                        rs.getTimestamp("DeletedAt")
                );
                menu.setRestaurantName(rs.getString("RestaurantName"));
                menus.add(menu);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return menus;
    }

    @Override
    public void updateMenu(Menu menu) {
        String query = "UPDATE Menu SET RestaurantID=?, ItemName=?, Description=?, Price=?, IsAvailable=?, Category=?, ImagePath=?, Discount=?, UpdatedAt=? WHERE MenuID=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, menu.getRestaurantId());
            pstmt.setString(2, menu.getItemName());
            pstmt.setString(3, menu.getDescription());
            pstmt.setDouble(4, menu.getPrice());
            pstmt.setBoolean(5, menu.isAvailable());
            pstmt.setString(6, menu.getCategory());
            pstmt.setString(7, menu.getImagePath());
            pstmt.setInt(8, menu.getDiscount());
            pstmt.setTimestamp(9, new java.sql.Timestamp(System.currentTimeMillis()));
            pstmt.setInt(10, menu.getMenuId());
            pstmt.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteMenu(int menuId) {
        String query = "DELETE FROM Menu WHERE MenuID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, menuId);
            pstmt.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
