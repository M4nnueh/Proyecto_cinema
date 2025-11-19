package com.mycompany.proyecto_cinema.DAO;

import com.mycompany.proyecto_cinema.controller.ConexionBD;
import com.mycompany.proyecto_cinema.model.Usuario;
import java.sql.*;

public class UsuarioDAO {

    // =============== LOGIN ==================
    public Usuario login(String email, String password) {

        String sql = "SELECT * FROM usuarios WHERE email = ? AND password = ?";

        try (Connection con = ConexionBD.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return new Usuario(
                        rs.getInt("id"),
                        rs.getString("nombre"),
                        rs.getString("email"),
                        rs.getString("password"),
                        rs.getString("rol")
                );

                
            }

        } catch (SQLException e) {
            System.out.println("Error LOGIN UsuarioDAO: " + e.getMessage());
        }

        return null;
    }

    // =============== OBTENER NOMBRE ==================
    public String getNombreByEmail(String email) {

        String sql = "SELECT nombre FROM usuarios WHERE email = ?";

        try (Connection con = ConexionBD.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getString("nombre");
            }

        } catch (SQLException e) {
            System.out.println("Error getNombreByEmail: " + e.getMessage());
        }

        return null;
    }

    // =============== OBTENER USUARIO COMPLETO ==================
    public Usuario getUsuarioByEmail(String email) {

        String sql = "SELECT * FROM usuarios WHERE email = ?";

        try (Connection con = ConexionBD.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return new Usuario(
                        rs.getInt("id"),
                        rs.getString("nombre"),
                        rs.getString("email"),
                        rs.getString("password"),
                        rs.getString("rol")
                );

            }

        } catch (SQLException e) {
            System.out.println("Error getUsuarioByEmail: " + e.getMessage());
        }

        return null;
    }

    // =============== REGISTRAR USUARIO ==================
    public boolean registrarUsuario(Usuario u) {

        String sql = "INSERT INTO usuarios (nombre, email, password, rol) VALUES (?, ?, ?, ?)";

        try (Connection con = ConexionBD.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, u.getNombre());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getClave());
            ps.setString(4, u.getRol());

            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error registrarUsuario: " + e.getMessage());
        }

        return false;
    }

    // =============== VERIFICAR SI EMAIL YA EXISTE ==================
    public boolean existeEmail(String email) {

        String sql = "SELECT id FROM usuarios WHERE email = ?";

        try (Connection con = ConexionBD.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();
            return rs.next();

        } catch (SQLException e) {
            System.out.println("Error existeEmail: " + e.getMessage());
        }

        return false;
    }
}
