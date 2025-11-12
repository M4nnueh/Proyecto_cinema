package com.mycompany.proyecto_cinema.servlets;

import com.mycompany.proyecto_cinema.controller.ConexionBD;
import javax.servlet.*;
import javax.servlet.http.*;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;

public class TestConexion extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html;charset=UTF-8");
        PrintWriter out = resp.getWriter();

        Connection con = ConexionBD.getConnection();

        if (con != null) {
            out.println("<h1 style='color:green'>Conexión exitosa a PostgreSQL ✅</h1>");
        } else {
            out.println("<h1 style='color:red'>No se pudo conectar ❌</h1>");
        }
    }
}
