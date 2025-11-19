package com.mycompany.proyecto_cinema.DAO;

import com.mycompany.proyecto_cinema.controller.ConexionBD;
import com.mycompany.proyecto_cinema.model.Ticket;
import java.sql.*;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class TicketDAO {

    public boolean crearTicket(Ticket t) {
        String sql = "INSERT INTO ticket(id_funcion, id_asiento, id_usuario, id_metodo_pago, precio) "
                + "VALUES(?,?,?,?,?)";

        try (Connection con = ConexionBD.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, t.getIdFuncion());
            ps.setInt(2, t.getIdAsiento());
            ps.setInt(3, t.getIdUsuario());
            ps.setInt(4, t.getid_metodo_pago());
            ps.setBigDecimal(5, t.getPrecio());

            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error TicketDAO.crearTicket: " + e.getMessage());
            return false;
        }
    }

    public boolean asientoOcupado(int idFuncion, int idAsiento) {
        String sql = "SELECT id FROM ticket WHERE id_funcion=? AND id_asiento=?";

        try (Connection con = ConexionBD.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idFuncion);
            ps.setInt(2, idAsiento);

            ResultSet rs = ps.executeQuery();
            return rs.next();

        } catch (SQLException e) {
            System.out.println("Error TicketDAO.asientoOcupado: " + e.getMessage());
            return true; // considerarlo ocupado si hay error
        }
    }

    public Integer crearTicketYRetornarID(Ticket t) {
        String sql = "INSERT INTO ticket (id_funcion, id_asiento, id_usuario, id_metodo_pago, precio) "
                + "VALUES (?, ?, ?, ?, ?) RETURNING id";

        try (Connection con = ConexionBD.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, t.getIdFuncion());
            ps.setInt(2, t.getIdAsiento());
            ps.setInt(3, t.getIdUsuario());
            ps.setInt(4, t.getid_metodo_pago());   // ATENCIÓN: CAMBIO
            ps.setBigDecimal(5, t.getPrecio());

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt("id");  // ← porque tu PK se llama "id"
            }

        } catch (SQLException e) {
            System.out.println("ERROR TicketDAO.crearTicketYRetornarID: " + e.getMessage());
        }

        return null;
    }

    public List<Ticket> getTicketsPorUsuario(int idUsuario) {
        List<Ticket> tickets = new ArrayList<>();
        String sql = "SELECT * FROM ticket WHERE id_usuario = ? ORDER BY id DESC";

        try (Connection con = ConexionBD.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idUsuario);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Ticket t = new Ticket(
                        rs.getInt("id_funcion"),
                        rs.getInt("id_asiento"),
                        rs.getInt("id_usuario"),
                        rs.getInt("id_metodo_pago"),
                        rs.getBigDecimal("precio")
                );
                t.setId(rs.getInt("id")); // asignar el ID generado
                tickets.add(t);
            }

        } catch (SQLException e) {
            System.out.println("Error TicketDAO.getTicketsPorUsuario: " + e.getMessage());
        }

        return tickets;

    }}
