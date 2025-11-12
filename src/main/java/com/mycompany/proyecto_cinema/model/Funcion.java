package com.mycompany.proyecto_cinema.model;

public class Funcion {
    private int id;
    private String horario;
    private String sala;

    public Funcion(){}

    public Funcion(int id, String horario, String sala) {
        this.id = id;
        this.horario = horario;
        this.sala = sala;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getHorario() { return horario; }
    public void setHorario(String horario) { this.horario = horario; }

    public String getSala() { return sala; }
    public void setSala(String sala) { this.sala = sala; }
}
