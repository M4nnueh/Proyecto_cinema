package com.mycompany.proyecto_cinema.DAO;

import com.mycompany.proyecto_cinema.controller.ConexionBD;
import com.mycompany.proyecto_cinema.model.Asiento;

import java.sql.*;
import java.util.*;

public class AsientoDAO {

    public List<Asiento> getAsientosByFuncion(int idFuncion) {
        List<Asiento> lista = new ArrayList<>();

        String sql = "SELECT a.* FROM asiento a " +
                     "JOIN funcion f ON f.id_sala = a.id_sala " +
                     "WHERE f.id = ? " +
                     "ORDER BY a.codigo";

        try (Connection con = ConexionBD.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idFuncion);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Asiento a = new Asiento(
                    rs.getInt("id"),
                    rs.getInt("id_sala"),
                    rs.getString("codigo"),
                    rs.getBoolean("ocupado")
                );

                lista.add(a);
            }

        } catch (Exception e) {
            System.out.println("Error AsientoDAO: " + e.getMessage());
        }

        return lista;
    }
    public List<Asiento> getAsientosDisponibles(int idFuncion) {
    List<Asiento> lista = new ArrayList<>();

    String sql = "SELECT a.* FROM asiento a " +
                 "JOIN funcion f ON f.id_sala = a.id_sala " +
                 "WHERE f.id = ? AND a.ocupado = FALSE " +
                 "ORDER BY a.codigo";

    try (Connection con = ConexionBD.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, idFuncion);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Asiento asiento = new Asiento(
                rs.getInt("id"),
                rs.getInt("id_sala"),
                rs.getString("codigo"),
                rs.getBoolean("ocupado")
            );

            lista.add(asiento);
        }

    } catch (Exception e) {
        System.out.println("Error getAsientosDisponibles: " + e.getMessage());
    }

    return lista;
}

}
