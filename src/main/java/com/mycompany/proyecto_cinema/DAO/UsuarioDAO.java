package com.mycompany.proyecto_cinema.DAO;

import com.mycompany.proyecto_cinema.model.Usuario;
import com.mycompany.proyecto_cinema.controller.ConexionBD;
import java.sql.*;

public class UsuarioDAO {

    public boolean registrar(Usuario u) {
        String sql = "INSERT INTO usuarios(nombre, email, clave) VALUES(?,?,?)";
        try {
            Connection con = ConexionBD.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, u.getNombre());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getClave());
            ps.executeUpdate();
            con.close(); // <-- IMPORTANTE
            return true;
        } catch (Exception e) {
            e.printStackTrace(); // <-- VER ERROR REAL
            return false;
        }
    }

    public Usuario login(String email, String clave) {
        String sql = "SELECT * FROM usuarios WHERE email=? AND clave=?";
        try {
            Connection con = ConexionBD.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, clave);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Usuario u = new Usuario();
                u.setId(rs.getInt("id"));
                u.setNombre(rs.getString("nombre"));
                u.setEmail(rs.getString("email"));
                return u;
            }
        } catch (Exception e) {
            e.printStackTrace();

        }
        return null;
    }

    public String getNombreByEmail(String email) {
        String sql = "SELECT nombre FROM usuarios WHERE email=?";

        try {
            Connection con = ConexionBD.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getString("nombre");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }
}
