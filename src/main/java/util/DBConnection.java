package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Provides JDBC connections using environment variables with local development fallbacks.
 */
public class DBConnection {

    private static final String DEFAULT_URL = "jdbc:mysql://localhost:3306/hiresync?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DEFAULT_USER = "root";
    private static final String DEFAULT_PASS = "Sarthak@2006";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError("MySQL JDBC Driver not found: " + e.getMessage());
        }
    }

    public static Connection getConnection() {
        String url = getConfig("HIRESYNC_DB_URL", DEFAULT_URL);
        String user = getConfig("HIRESYNC_DB_USER", DEFAULT_USER);
        String password = getConfig("HIRESYNC_DB_PASS", DEFAULT_PASS);
        try {
            return DriverManager.getConnection(url, user, password);
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    private static String getConfig(String envKey, String fallback) {
        String value = System.getenv(envKey);
        return (value != null && !value.trim().isEmpty()) ? value.trim() : fallback;
    }
}
