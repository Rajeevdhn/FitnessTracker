package com.fitnesstracker.utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnUtils {
    private static final String hostName = getEnv("DB_HOST", "localhost");
    private static final int portNumber = Integer.parseInt(getEnv("DB_PORT", "3306"));
    private static final String dbName = getEnv("DB_NAME", "fitness_tracker_db");
    private static final String dbUtils = "?useUnicode=true&useJDBCCompliantTimezoneShift=true&useLegacyDatetimeCode=false&serverTimezone=UTC&autoReconnect=true&useSSL=false";
    private static final String userName = getEnv("DB_USER", "root");
    private static final String userPassword = getEnv("DB_PASSWORD", "");

    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String dbURL = "jdbc:mysql://" + hostName + ":" + portNumber + "/" + dbName + dbUtils;
            return DriverManager.getConnection(dbURL, userName, userPassword);
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    private static String getEnv(String key, String defaultValue) {
        String value = System.getenv(key);
        return value != null && !value.isEmpty() ? value : defaultValue;
    }
}
