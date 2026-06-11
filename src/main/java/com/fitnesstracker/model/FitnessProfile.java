package com.fitnesstracker.model;

public class FitnessProfile {
    private int profileId;
    private int userId;
    private double height;
    private double weight;
    private String goal;
    private String activityLevel;

    public FitnessProfile() {}

    public FitnessProfile(int profileId, int userId, double height, double weight, String goal, String activityLevel) {
        this.profileId = profileId;
        this.userId = userId;
        this.height = height;
        this.weight = weight;
        this.goal = goal;
        this.activityLevel = activityLevel;
    }

    public int getProfileId() { return profileId; }
    public void setProfileId(int profileId) { this.profileId = profileId; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public double getHeight() { return height; }
    public void setHeight(double height) { this.height = height; }
    public double getWeight() { return weight; }
    public void setWeight(double weight) { this.weight = weight; }
    public String getGoal() { return goal; }
    public void setGoal(String goal) { this.goal = goal; }
    public String getActivityLevel() { return activityLevel; }
    public void setActivityLevel(String activityLevel) { this.activityLevel = activityLevel; }
}
