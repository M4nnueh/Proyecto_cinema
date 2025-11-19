package com.mycompany.proyecto_cinema.servlets;

import com.mycompany.proyecto_cinema.DAO.UsuarioDAO;
import com.mycompany.proyecto_cinema.model.Usuario;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class RegistroServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String nombre = req.getParameter("nombre");
        String email = req.getParameter("email");
        String clave = req.getParameter("password");

        // Rol por defecto (ENUM en PostgreSQL)
        String rol = "USER";

        // Validación simple
        if (nombre == null || email == null || clave == null ||
            nombre.trim().isEmpty() || email.trim().isEmpty() || clave.trim().isEmpty()) {

            resp.sendRedirect("registro.jsp?msg=campos_vacios");
            return;
        }

        Usuario nuevo = new Usuario();
        nuevo.setNombre(nombre.trim());
        nuevo.setEmail(email.trim());
        nuevo.setClave(clave);
        nuevo.setRol(rol);

        UsuarioDAO dao = new UsuarioDAO();

        boolean registro = dao.registrarUsuario(nuevo);

        if (registro) {
            resp.sendRedirect("Login.jsp?msg=registro_ok");
        } else {
            resp.sendRedirect("registro.jsp?msg=error");
        }
    }
}
