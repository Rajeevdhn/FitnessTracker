package com.fitnesstracker.dao;

import com.fitnesstracker.model.TrackingSession;
import com.fitnesstracker.utils.DatabaseConnUtils;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class TrackingDAO {

    public boolean addSession(TrackingSession session) {
        String sql = "INSERT INTO tracking_sessions (user_id, date, duration, calories_burned, steps_count, heart_rate_avg, tracking_type) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DatabaseConnUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, session.getUserId());
            stmt.setDate(2, session.getDate());
            stmt.setInt(3, session.getDuration());
            stmt.setDouble(4, session.getCaloriesBurned());
            stmt.setInt(5, session.getStepsCount());
            stmt.setInt(6, session.getHeartRateAvg());
            stmt.setString(7, session.getTrackingType());
            int affectedRows = stmt.executeUpdate();
            return affectedRows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<TrackingSession> getSessionsByUserId(int userId) {
        List<TrackingSession> sessions = new ArrayList<>();
        String sql = "SELECT * FROM tracking_sessions WHERE user_id = ? ORDER BY date DESC";
        try (Connection conn = DatabaseConnUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    TrackingSession session = new TrackingSession();
                    session.setSessionId(rs.getInt("session_id"));
                    session.setUserId(rs.getInt("user_id"));
                    session.setDate(rs.getDate("date"));
                    session.setDuration(rs.getInt("duration"));
                    session.setCaloriesBurned(rs.getDouble("calories_burned"));
                    session.setStepsCount(rs.getInt("steps_count"));
                    session.setHeartRateAvg(rs.getInt("heart_rate_avg"));
                    session.setTrackingType(rs.getString("tracking_type"));
                    sessions.add(session);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return sessions;
    }
}
