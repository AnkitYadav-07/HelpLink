package db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnector {
    private static Connection connection = null;

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            // ✅ Update with your actual database name
            String url = "jdbc:mysql://localhost:3306/helplink?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
            String user = "root";
            String password = ""; // ✅ XAMPP MySQL default is empty password

            connection = DriverManager.getConnection(url, user, password);
            System.out.println("✅ DB Connected Successfully.");
        } catch (Exception e) {
            System.out.println("❌ DB Connection Failed:");
            e.printStackTrace();
        }
    }

    public static Connection getConnection() {
        try {
            if (connection == null || connection.isClosed()) {
                // Reconnect if closed
                String url = "jdbc:mysql://localhost:3306/helplink?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
                connection = DriverManager.getConnection(url, "root", "");
                System.out.println("🔁 DB Reconnected.");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return connection;
    }
}