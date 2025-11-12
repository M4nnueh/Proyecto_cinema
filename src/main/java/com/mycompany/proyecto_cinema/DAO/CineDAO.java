package com.mycompany.proyecto_cinema.DAO;

import com.mycompany.proyecto_cinema.controller.ConexionBD;
import com.mycompany.proyecto_cinema.model.Cine;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.List;
import java.util.ArrayList;


public class CineDAO {
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    
    public List<Cine> listar(){
        List<Cine> lista = new ArrayList<>();
        String sql = "SELECT * FROM cine";
        try{
            con = ConexionBD.getConnection();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while(rs.next()){
                lista.add(new Cine(
                    rs.getInt("id"),
                    rs.getString("nombre"),
                    rs.getString("direccion")
                ));
            }
        } catch(Exception e){}
        return lista;
    }
}
