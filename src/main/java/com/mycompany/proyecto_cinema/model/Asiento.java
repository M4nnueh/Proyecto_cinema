package com.mycompany.proyecto_cinema.model;

public class Asiento {
    private int id;
    private String codigo;
    private boolean ocupado;

    public Asiento(){}

    public Asiento(int id, String codigo, boolean ocupado) {
        this.id = id;
        this.codigo = codigo;
        this.ocupado = ocupado;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getCodigo() { return codigo; }
    public void setCodigo(String codigo) { this.codigo = codigo; }

    public boolean isOcupado() { return ocupado; }
    public void setOcupado(boolean ocupado) { this.ocupado = ocupado; }
}
