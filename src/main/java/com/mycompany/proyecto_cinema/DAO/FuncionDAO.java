package com.mycompany.proyecto_cinema.DAO;

import com.mycompany.proyecto_cinema.controller.ConexionBD;
import com.mycompany.proyecto_cinema.model.Funcion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.List;
import java.util.ArrayList;

public class FuncionDAO {
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    public List<Funcion> listarPorCineYPelicula(int cineId, int peliculaId){
        List<Funcion> lista = new ArrayList<>();
        String sql = "SELECT * FROM funcion WHERE cine_id=? AND pelicula_id=?";
        try {
            con = ConexionBD.getConnection();
            ps = con.prepareStatement(sql);
            ps.setInt(1, cineId);
            ps.setInt(2, peliculaId);
            rs = ps.executeQuery();
            while(rs.next()){
                lista.add(new Funcion(
                    rs.getInt("id"),
                    rs.getString("horario"),
                    rs.getString("sala")
                ));
            }
        } catch(Exception e){}
        return lista;
    }
}
