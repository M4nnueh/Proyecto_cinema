package com.mycompany.proyecto_cinema.DAO;

import com.mycompany.proyecto_cinema.model.pelicula;
import com.mycompany.proyecto_cinema.controller.ConexionBD;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PeliculaDAO {

    private Connection cn;

    public PeliculaDAO() {
        cn = ConexionBD.getConnection();
    }

    // ---------------------------------------------
    // LISTAR TODAS
    // ---------------------------------------------
    public List<pelicula> listar() {
        List<pelicula> lista = new ArrayList<>();
        String sql = "SELECT * FROM pelicula ORDER BY estreno ASC";

        try (PreparedStatement ps = cn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(mapPelicula(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }

    // ---------------------------------------------
    // OBTENER POR ID
    // ---------------------------------------------
    public pelicula getPelicula(int id) {
        pelicula p = null;
        String sql = "SELECT * FROM pelicula WHERE id = ?";

        try (PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    p = mapPelicula(rs);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return p;
    }

    // ---------------------------------------------
    // INSERTAR
    // ---------------------------------------------
    public void guardar(pelicula p) {

        String sql = "INSERT INTO pelicula(titulo, sinopsis, estreno, genero, "
                + "clasificacion, duracion, imagen, director, estado) "
                + " VALUES(?,?,?,?,?,?,?,?,?)";

        try (PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, p.getTitulo());
            ps.setString(2, p.getSinopsis());
            ps.setDate(3, p.getEstreno());
            ps.setString(4, p.getGenero());
            ps.setString(5, p.getClasificacion());
            ps.setInt(6, p.getDuracion());
            ps.setString(7, p.getImagen());
            ps.setString(8, p.getDirector());
            ps.setString(9, p.getEstado());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ---------------------------------------------
    // ACTUALIZAR
    // ---------------------------------------------
    public void actualizar(pelicula p) {

        String sql = "UPDATE pelicula SET titulo=?, sinopsis=?, estreno=?, genero=?, "
                + "clasificacion=?, duracion=?, imagen=?, director=?, estado=? "
                + " WHERE id=?";

        try (PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, p.getTitulo());
            ps.setString(2, p.getSinopsis());
            ps.setDate(3, p.getEstreno());
            ps.setString(4, p.getGenero());
            ps.setString(5, p.getClasificacion());
            ps.setInt(6, p.getDuracion());
            ps.setString(7, p.getImagen());
            ps.setString(8, p.getDirector());
            ps.setString(9, p.getEstado());
            ps.setInt(10, p.getId());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ---------------------------------------------
    // ELIMINAR
    // ---------------------------------------------
    public void eliminar(int id) {

        String sql = "DELETE FROM pelicula WHERE id=?";

        try (PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ---------------------------------------------
    // LISTAR EN CARTELERA
    // ---------------------------------------------
    public List<pelicula> listarEnCartelera() {
        return listarPorEstado("EN_CARTELERA");
    }

    // ---------------------------------------------
    // LISTAR PRÓXIMAMENTE
    // ---------------------------------------------
    public List<pelicula> listarProximamente() {
        return listarPorEstado("PROXIMAMENTE");
    }

    // ---------------------------------------------
    // LISTAR POR ESTADO (GENÉRICO)
    // ---------------------------------------------
    public List<pelicula> listarPorEstado(String estado) {
        List<pelicula> lista = new ArrayList<>();
        String sql = "SELECT * FROM pelicula WHERE estado = ? ORDER BY estreno ASC";

        try (PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, estado);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapPelicula(rs));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }

    // ---------------------------------------------
    // MAPEAR RESULTSET A OBJETO
    // ---------------------------------------------
    private pelicula mapPelicula(ResultSet rs) throws SQLException {
        pelicula p = new pelicula();

        p.setId(rs.getInt("id"));
        p.setTitulo(rs.getString("titulo"));
        p.setSinopsis(rs.getString("sinopsis"));
        p.setEstreno(rs.getDate("estreno"));
        p.setGenero(rs.getString("genero"));
        p.setClasificacion(rs.getString("clasificacion"));
        p.setDuracion(rs.getInt("duracion"));
        p.setImagen(rs.getString("imagen"));
        p.setDirector(rs.getString("director"));
        p.setEstado(rs.getString("estado"));

        return p;
    }
}
