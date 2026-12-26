package cinema;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/** Opens database connections. Settings come from environment variables, never from code. */
public final class Db {
    private Db() {}

    public static Connection connect() throws SQLException {
        try {
            Class.forName("org.mariadb.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("Database driver not found", e);
        }
        return DriverManager.getConnection(setting("DB_URL"), setting("DB_USER"), setting("DB_PASSWORD"));
    }

    private static String setting(String name) {
        String value = System.getenv(name);
        if (value == null || value.isEmpty()) throw new IllegalStateException("Set the " + name + " environment variable");
        return value;
    }
}
