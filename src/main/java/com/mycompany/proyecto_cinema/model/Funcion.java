package com.mycompany.proyecto_cinema.model;

import java.time.LocalDate;
import java.time.LocalTime;

public class Funcion {

    private int id;
    private int idPelicula;
    private int idSala;
    private LocalDate fecha;
    private LocalTime hora;
    private String idioma;
    private String formato;

    public Funcion() {
    }

    public Funcion(int id, int idPelicula, int idSala, LocalDate fecha, LocalTime hora, String idioma, String formato) {

        this.id = id;
        this.idPelicula = idPelicula;
        this.idSala = idSala;
        this.fecha = fecha;
        this.hora = hora;
        this.idioma = idioma;
        this.formato = formato;
    }

    // getters y setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getIdPelicula() {
        return idPelicula;
    }

    public void setIdPelicula(int idPelicula) {
        this.idPelicula = idPelicula;
    }

    public int getIdSala() {
        return idSala;
    }

    public void setIdSala(int idSala) {
        this.idSala = idSala;
    }

    public LocalDate getFecha() {
        return fecha;
    }

    public void setFecha(LocalDate fecha) {
        this.fecha = fecha;
    }

    public LocalTime getHora() {
        return hora;
    }

    public void setHora(LocalTime hora) {
        this.hora = hora;
    }

    public String getIdioma() {
        return idioma;
    }

    public void setIdioma(String idioma) {
        this.idioma = idioma;
    }

    public String getFormato() {
        return formato;
    }

    public void setFormato(String formato) {
        this.formato = formato;
    }
}
