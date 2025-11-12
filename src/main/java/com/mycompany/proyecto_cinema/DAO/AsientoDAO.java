package com.mycompany.proyecto_cinema.DAO;

import com.mycompany.proyecto_cinema.controller.ConexionBD;
import com.mycompany.proyecto_cinema.model.Asiento;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class AsientoDAO {
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    public List<Asiento> listar(int funcionId){
        List<Asiento> lista = new ArrayList<>();
        String sql = "SELECT * FROM asiento WHERE funcion_id=?";
        try {
            con = ConexionBD.getConnection();
            ps = con.prepareStatement(sql);
            ps.setInt(1, funcionId);
            rs = ps.executeQuery();

            while(rs.next()){
                lista.add(new Asiento(
                    rs.getInt("id"),
                    rs.getString("codigo"),
                    rs.getBoolean("ocupado")
                ));
            }

        } catch(Exception e){}
        return lista;
    }

    public void ocupar(int asientoId){
        String sql = "UPDATE asiento SET ocupado = TRUE WHERE id=?";
        try{
            con = ConexionBD.getConnection();
            ps = con.prepareStatement(sql);
            ps.setInt(1, asientoId);
            ps.executeUpdate();
        }catch(Exception e){}
    }
}
