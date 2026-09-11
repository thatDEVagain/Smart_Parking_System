package com.smartparking.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String DEFAULT_HOST = "localhost";
    private static final String DEFAULT_PORT = "3306";
    private static final String DEFAULT_DB = "smart_parking";
    private static final String DEFAULT_USER = "root";
    private static final String DEFAULT_PASS = "";

    private static String host = System.getenv("DB_HOST") != null ? System.getenv("DB_HOST") : DEFAULT_HOST;
    private static String port = System.getenv("DB_PORT") != null ? System.getenv("DB_PORT") : DEFAULT_PORT;
    private static String dbName = System.getenv("DB_NAME") != null ? System.getenv("DB_NAME") : DEFAULT_DB;
    private static String user = System.getenv("DB_USER") != null ? System.getenv("DB_USER") : DEFAULT_USER;
    private static String pass = System.getenv("DB_PASS") != null ? System.getenv("DB_PASS") : DEFAULT_PASS;
    private static String dbUrl = System.getenv("DB_URL");
    private static String ssl = System.getenv("DB_SSL") != null 
            ? System.getenv("DB_SSL") 
            : ("localhost".equalsIgnoreCase(host) ? "false" : "true");

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            try {
                Class.forName("com.mysql.jdbc.Driver");
            } catch (ClassNotFoundException ex) {
                System.err.println("[DBConnection] MySQL JDBC Driver not found: " + ex.getMessage());
            }
        }
    }

    public static Connection getConnection() throws SQLException {
        if (dbUrl != null && !dbUrl.trim().isEmpty()) {
            String cleanUrl = dbUrl.startsWith("jdbc:") ? dbUrl : "jdbc:" + dbUrl;
            return DriverManager.getConnection(cleanUrl);
        }
        String url = "jdbc:mysql://" + host + ":" + port + "/" + dbName +
                "?useSSL=" + ssl + "&allowPublicKeyRetrieval=true&serverTimezone=UTC&characterEncoding=UTF-8";
        return DriverManager.getConnection(url, user, pass);
    }

    public static void setConfig(String newHost, String newPort, String newDb, String newUser, String newPass) {
        if (newHost != null) host = newHost;
        if (newPort != null) port = newPort;
        if (newDb != null) dbName = newDb;
        if (newUser != null) user = newUser;
        if (newPass != null) pass = newPass;
    }

    public static String getDbName() {
        return dbName;
    }
}
