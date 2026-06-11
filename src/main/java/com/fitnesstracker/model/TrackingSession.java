package com.fitnesstracker.model;

import java.sql.Date;

public class TrackingSession {
    private int sessionId;
    private int userId;
    private Date date;
    private int duration;
    private double caloriesBurned;
    private int stepsCount;
    private int heartRateAvg;
    private String trackingType;

    public TrackingSession() {}

    public TrackingSession(int sessionId, int userId, Date date, int duration, double caloriesBurned, int stepsCount, int heartRateAvg, String trackingType) {
        this.sessionId = sessionId;
        this.userId = userId;
        this.date = date;
        this.duration = duration;
        this.caloriesBurned = caloriesBurned;
        this.stepsCount = stepsCount;
        this.heartRateAvg = heartRateAvg;
        this.trackingType = trackingType;
    }

    public int getSessionId() { return sessionId; }
    public void setSessionId(int sessionId) { this.sessionId = sessionId; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public Date getDate() { return date; }
    public void setDate(Date date) { this.date = date; }
    public int getDuration() { return duration; }
    public void setDuration(int duration) { this.duration = duration; }
    public double getCaloriesBurned() { return caloriesBurned; }
    public void setCaloriesBurned(double caloriesBurned) { this.caloriesBurned = caloriesBurned; }
    public int getStepsCount() { return stepsCount; }
    public void setStepsCount(int stepsCount) { this.stepsCount = stepsCount; }
    public int getHeartRateAvg() { return heartRateAvg; }
    public void setHeartRateAvg(int heartRateAvg) { this.heartRateAvg = heartRateAvg; }
    public String getTrackingType() { return trackingType; }
    public void setTrackingType(String trackingType) { this.trackingType = trackingType; }
}
