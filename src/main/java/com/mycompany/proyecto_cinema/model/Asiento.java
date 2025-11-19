package com.mycompany.proyecto_cinema.model;

public class Asiento {

    private int id;
    private int idSala;
    private String codigo;
    private boolean ocupado;

    public Asiento(int id, int idSala, String codigo, boolean ocupado) {
        this.id = id;
        this.idSala = idSala;
        this.codigo = codigo;
        this.ocupado = ocupado;
    }

    public int getId() { return id; }
    public int getIdSala() { return idSala; }
    public String getCodigo() { return codigo; }
    public boolean isOcupado() { return ocupado; }

    public void setId(int id) { this.id = id; }
    public void setIdSala(int idSala) { this.idSala = idSala; }
    public void setCodigo(String codigo) { this.codigo = codigo; }
    public void setOcupado(boolean ocupado) { this.ocupado = ocupado; }
}
