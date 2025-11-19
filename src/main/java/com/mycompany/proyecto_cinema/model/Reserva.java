package com.mycompany.proyecto_cinema.model;

import java.sql.Timestamp;

public class Reserva {
    private int id;
    private int idUsuario;
    private int idFuncion;
    private int idAsiento;
    private Timestamp fechaReserva;
    private String estado;

    public Reserva() {}

    public Reserva(int id, int idUsuario, int idFuncion, int idAsiento, Timestamp fechaReserva, String estado) {
        this.id = id;
        this.idUsuario = idUsuario;
        this.idFuncion = idFuncion;
        this.idAsiento = idAsiento;
        this.fechaReserva = fechaReserva;
        this.estado = estado;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getIdUsuario() { return idUsuario; }
    public void setIdUsuario(int idUsuario) { this.idUsuario = idUsuario; }

    public int getIdFuncion() { return idFuncion; }
    public void setIdFuncion(int idFuncion) { this.idFuncion = idFuncion; }

    public int getIdAsiento() { return idAsiento; }
    public void setIdAsiento(int idAsiento) { this.idAsiento = idAsiento; }

    public Timestamp getFechaReserva() { return fechaReserva; }
    public void setFechaReserva(Timestamp fechaReserva) { this.fechaReserva = fechaReserva; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }
}
