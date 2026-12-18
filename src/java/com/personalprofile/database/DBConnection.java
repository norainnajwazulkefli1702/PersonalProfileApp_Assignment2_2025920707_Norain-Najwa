
package com.personalprofile.database;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    public static Connection getConnection() {

        Connection connection = null;

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            connection = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/student_profiles?useUnicode=true&characterEncoding=UTF-8&connectionCollation=utf8mb4_unicode_ci",
                "root",
                ""
            );

        } catch (ClassNotFoundException | SQLException e) {

            System.out.println("Database Connection Failed: " + e.getMessage());

        }

        return connection;
    }
}
