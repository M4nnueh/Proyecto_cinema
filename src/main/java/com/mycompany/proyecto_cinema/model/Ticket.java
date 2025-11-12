package com.mycompany.proyecto_cinema.model;

public class Ticket {
    private int id;
    private int usuarioId;
    private int asientoId;

    public Ticket(){}

    public Ticket(int id, int usuarioId, int asientoId) {
        this.id = id;
        this.usuarioId = usuarioId;
        this.asientoId = asientoId;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUsuarioId() { return usuarioId; }
    public void setUsuarioId(int usuarioId) { this.usuarioId = usuarioId; }

    public int getAsientoId() { return asientoId; }
    public void setAsientoId(int asientoId) { this.asientoId = asientoId; }
}
