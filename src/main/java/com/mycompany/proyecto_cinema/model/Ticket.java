package com.mycompany.proyecto_cinema.model;

import java.math.BigDecimal;

public class Ticket {

    private int id;
    private int idFuncion;
    private int idAsiento;
    private int idUsuario;
    private int id_metodo_pago;   // ← CAMBIADO
    private BigDecimal precio;

    public Ticket() {
    }

    public Ticket(int idFuncion, int idAsiento, int idUsuario, int id_metodo_pago, BigDecimal precio) {
        this.idFuncion = idFuncion;
        this.idAsiento = idAsiento;
        this.idUsuario = idUsuario;
        this.id_metodo_pago = id_metodo_pago;
        this.precio = precio;
    }

    // getters y setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getIdFuncion() {
        return idFuncion;
    }

    public void setIdFuncion(int idFuncion) {
        this.idFuncion = idFuncion;
    }

    public int getIdAsiento() {
        return idAsiento;
    }

    public void setIdAsiento(int idAsiento) {
        this.idAsiento = idAsiento;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public int getid_metodo_pago() {
        return id_metodo_pago;
    }

    public void setid_metodo_pago(int id_metodo_pago) {
        this.id_metodo_pago = id_metodo_pago;
    }

    public BigDecimal getPrecio() {
        return precio;
    }

    public void setPrecio(BigDecimal precio) {
        this.precio = precio;
    }
}
