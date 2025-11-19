package com.mycompany.proyecto_cinema.DAO;

import com.mycompany.proyecto_cinema.controller.ConexionBD;
import com.mycompany.proyecto_cinema.model.Funcion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Time;
import java.util.ArrayList;
import java.util.List;
import java.time.LocalDate;
import java.time.LocalTime;

public class FuncionDAO {

    public List<Funcion> getFuncionesByPelicula(int idPelicula) {
        List<Funcion> lista = new ArrayList<>();
        String sql = "SELECT * FROM funcion WHERE id_pelicula = ? ORDER BY fecha, hora";

        try (Connection con = ConexionBD.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idPelicula);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    // usa java.sql.Date y java.sql.Time y conviértelos a java.time
                    java.sql.Date sqlDate = rs.getDate("fecha");   // <-- java.sql.Date explícito
                    Time sqlTime = rs.getTime("hora");            // java.sql.Time

                    LocalDate fecha = (sqlDate != null) ? sqlDate.toLocalDate() : null;
                    LocalTime hora = (sqlTime != null) ? sqlTime.toLocalTime() : null;

                    Funcion f = new Funcion(
                            rs.getInt("id"),
                            rs.getInt("id_pelicula"),
                            rs.getInt("id_sala"),
                            fecha,
                            hora,
                            rs.getString("idioma"),
                            rs.getString("formato")
                    );

                    lista.add(f);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Error FuncionDAO: " + e.getMessage());
        }

        return lista;
    }

    public Funcion getById(int idFuncion) {
        String sql = "SELECT * FROM funcion WHERE id = ?";
        try (Connection con = ConexionBD.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idFuncion);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    java.sql.Date sqlDate = rs.getDate("fecha");
                    Time sqlTime = rs.getTime("hora");

                    LocalDate fecha = (sqlDate != null) ? sqlDate.toLocalDate() : null;
                    LocalTime hora = (sqlTime != null) ? sqlTime.toLocalTime() : null;

                    return new Funcion(
                            rs.getInt("id"),
                            rs.getInt("id_pelicula"),
                            rs.getInt("id_sala"),
                            fecha,
                            hora,
                            rs.getString("idioma"),
                            rs.getString("formato")
                    );
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public Funcion getFuncion(int idFuncion) {
        return getById(idFuncion); // reutiliza el método existente
    }

}
