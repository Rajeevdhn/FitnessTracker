package com.fitnesstracker.dao;

import com.fitnesstracker.model.FitnessProfile;
import com.fitnesstracker.model.User;
import com.fitnesstracker.utils.DatabaseConnUtils;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class UserDAO {

    public boolean registerUser(User user) {
        String sql = "INSERT INTO users (username, password, name, gender, date_of_birth) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DatabaseConnUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setString(1, user.getUsername());
            stmt.setString(2, user.getPassword());
            stmt.setString(3, user.getName());
            stmt.setString(4, user.getGender());
            stmt.setDate(5, user.getDateOfBirth());
            int affectedRows = stmt.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        user.setUserId(rs.getInt(1));
                        return true;
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public User loginUser(String username, String password) {
        String sql = "SELECT * FROM users WHERE username = ? AND password = ?";
        try (Connection conn = DatabaseConnUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, username);
            stmt.setString(2, password);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setUserId(rs.getInt("user_id"));
                    user.setUsername(rs.getString("username"));
                    user.setPassword(rs.getString("password"));
                    user.setName(rs.getString("name"));
                    user.setGender(rs.getString("gender"));
                    user.setDateOfBirth(rs.getDate("date_of_birth"));
                    return user;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public FitnessProfile getFitnessProfile(int userId) {
        String sql = "SELECT * FROM user_fitness_profile WHERE user_id = ?";
        try (Connection conn = DatabaseConnUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    FitnessProfile profile = new FitnessProfile();
                    profile.setProfileId(rs.getInt("profile_id"));
                    profile.setUserId(rs.getInt("user_id"));
                    profile.setHeight(rs.getDouble("height"));
                    profile.setWeight(rs.getDouble("weight"));
                    profile.setGoal(rs.getString("goal"));
                    profile.setActivityLevel(rs.getString("activity_level"));
                    return profile;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean saveOrUpdateFitnessProfile(FitnessProfile profile) {
        FitnessProfile existing = getFitnessProfile(profile.getUserId());
        String sql;
        if (existing == null) {
            sql = "INSERT INTO user_fitness_profile (height, weight, goal, activity_level, user_id) VALUES (?, ?, ?, ?, ?)";
        } else {
            sql = "UPDATE user_fitness_profile SET height = ?, weight = ?, goal = ?, activity_level = ? WHERE user_id = ?";
        }
        try (Connection conn = DatabaseConnUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setDouble(1, profile.getHeight());
            stmt.setDouble(2, profile.getWeight());
            stmt.setString(3, profile.getGoal());
            stmt.setString(4, profile.getActivityLevel());
            stmt.setInt(5, profile.getUserId());
            int affectedRows = stmt.executeUpdate();
            return affectedRows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
