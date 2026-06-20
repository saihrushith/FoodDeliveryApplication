package com.food.dao.implementation;

import com.food.dao.RestaurantDao;
import com.food.model.Restaurant;
import com.food.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RestaurantDaoImpl implements RestaurantDao {

    @Override
    public void addRestaurant(Restaurant restaurant) {
        String query = "INSERT INTO Restaurant (Name, CuisineType, DeliveryTime, Address, AdminUserID, Rating, IsActive, ImagePath) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, restaurant.getName());
            pstmt.setString(2, restaurant.getCuisineType());
            pstmt.setInt(3, restaurant.getDeliveryTime());
            pstmt.setString(4, restaurant.getAddress());
            pstmt.setInt(5, restaurant.getAdminUserId());
            pstmt.setDouble(6, restaurant.getRating());
            pstmt.setBoolean(7, restaurant.isActive());
            pstmt.setString(8, restaurant.getImagePath());
            pstmt.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Restaurant getRestaurant(int restaurantId) {
        String query = "SELECT * FROM Restaurant WHERE RestaurantID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, restaurantId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return new Restaurant(
                        rs.getInt("RestaurantID"),
                        rs.getString("Name"),
                        rs.getString("CuisineType"),
                        rs.getInt("DeliveryTime"),
                        rs.getString("Address"),
                        rs.getInt("AdminUserID"),
                        rs.getDouble("Rating"),
                        rs.getBoolean("IsActive"),
                        rs.getString("ImagePath")
                );
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public List<Restaurant> getAllRestaurants() {
        List<Restaurant> restaurants = new ArrayList<>();
        String query = "SELECT * FROM Restaurant";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                restaurants.add(new Restaurant(
                        rs.getInt("RestaurantID"),
                        rs.getString("Name"),
                        rs.getString("CuisineType"),
                        rs.getInt("DeliveryTime"),
                        rs.getString("Address"),
                        rs.getInt("AdminUserID"),
                        rs.getDouble("Rating"),
                        rs.getBoolean("IsActive"),
                        rs.getString("ImagePath")
                ));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return restaurants;
    }

    @Override
    public List<Restaurant> getRestaurantsByAdmin(int adminUserId) {
        List<Restaurant> restaurants = new ArrayList<>();
        String query = "SELECT * FROM Restaurant WHERE AdminUserID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, adminUserId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                restaurants.add(new Restaurant(
                        rs.getInt("RestaurantID"),
                        rs.getString("Name"),
                        rs.getString("CuisineType"),
                        rs.getInt("DeliveryTime"),
                        rs.getString("Address"),
                        rs.getInt("AdminUserID"),
                        rs.getDouble("Rating"),
                        rs.getBoolean("IsActive"),
                        rs.getString("ImagePath")
                ));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return restaurants;
    }

    @Override
    public void updateRestaurant(Restaurant restaurant) {
        String query = "UPDATE Restaurant SET Name=?, CuisineType=?, DeliveryTime=?, Address=?, AdminUserID=?, Rating=?, IsActive=?, ImagePath=? WHERE RestaurantID=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, restaurant.getName());
            pstmt.setString(2, restaurant.getCuisineType());
            pstmt.setInt(3, restaurant.getDeliveryTime());
            pstmt.setString(4, restaurant.getAddress());
            pstmt.setInt(5, restaurant.getAdminUserId());
            pstmt.setDouble(6, restaurant.getRating());
            pstmt.setBoolean(7, restaurant.isActive());
            pstmt.setString(8, restaurant.getImagePath());
            pstmt.setInt(9, restaurant.getRestaurantId());
            pstmt.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteRestaurant(int restaurantId) {
        String query = "DELETE FROM Restaurant WHERE RestaurantID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, restaurantId);
            pstmt.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
