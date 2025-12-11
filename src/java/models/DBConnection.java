package models;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private final String driver = "org.sqlite.JDBC";
    private final String url;

    public DBConnection(String absoluteDbPath) {
        this.url = "jdbc:sqlite:" + absoluteDbPath;
    }

    public Connection connect() throws SQLException {
        try {
            Class.forName(driver);
        } catch (ClassNotFoundException e) {
            throw new SQLException("SQLite JDBC Driver tidak ditemukan", e);
        }
        return DriverManager.getConnection(url);
    }
}
