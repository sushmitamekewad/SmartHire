package com.smarthire.config;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static void main(String[] args) {

        String url = "jdbc:mysql://localhost:3306/smarthire_db";
        String username = "root";
        String password = "Sush9075@";

        try (Connection connection =
                     DriverManager.getConnection(url, username, password)) {

            System.out.println("MySQL Connected Successfully!");
            System.out.println("Database: " +
                    connection.getCatalog());

        } catch (Exception e) {
            System.out.println("Database Connection Failed!");
            e.printStackTrace();
        }
    }
}