package com.mycompany.proyecto_cinema.controller;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexionBD {

    private static final String URL = "jdbc:postgresql://localhost:5432/cinema_db";
    private static final String USER = "cinema_user";
    private static final String PASSWORD = "user";

    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("org.postgresql.Driver");
            con = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println(" Conexion exitosa a PostgreSQL.");
        } catch (ClassNotFoundException | SQLException e) {
            System.out.println(" Error en conexion: " + e.getMessage());
        }
        return con;
    }
}

