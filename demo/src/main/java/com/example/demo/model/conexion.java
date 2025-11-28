package com.example.demo.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class conexion {

    private static final String URL =
        "jdbc:mysql://yamabiko.proxy.rlwy.net:12890/railway?useSSL=true&allowPublicKeyRetrieval=true";

    private static final String USER = "root";
    private static final String PASSWORD = "XcvEILfNCPaRZKDlXmLGBAQmqZaFKfZv";

    public static Connection getConnection() {
        Connection conexion = null;
        try {
            conexion = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Conexión exitosa a MySQL Railway");
        } catch (SQLException e) {
            System.out.println("Error al conectar a MySQL: " + e.getMessage());
        }
        return conexion;
    }
}
