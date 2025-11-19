package com.mycompany.proyecto_cinema.servlets;

import com.mycompany.proyecto_cinema.DAO.UsuarioDAO;
import com.mycompany.proyecto_cinema.model.Usuario;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        System.out.println("=== [LOGIN SERVLET] Inicio ===");

        String email = req.getParameter("email");
        String clave = req.getParameter("password");

        System.out.println("DEBUG: email param = " + email);
        System.out.println("DEBUG: password param = " + (clave != null ? "RECIBIDA" : "NULL"));

        if (email == null || clave == null) {
            System.out.println("ERROR: Parámetros faltantes en el formulario de login");
            resp.sendRedirect("Login.jsp?error=parametros");
            return;
        }

        UsuarioDAO dao = new UsuarioDAO();
        Usuario u = dao.login(email, clave);

        System.out.println("DEBUG: Resultado UsuarioDAO.login -> " + (u != null ? "ENCONTRADO" : "NO_ENCONTRADO"));

        if (u != null) {
            HttpSession sesion = req.getSession(true);
            System.out.println("DEBUG: Creada/recuperada sesión, id=" + sesion.getId());

            // Guardar email (clave para buscar al usuario en otros servlets)
            sesion.setAttribute("usuario", u.getEmail());
            // Guardar objeto completo y otros datos útiles
            sesion.setAttribute("usuarioCompleto", u);
            sesion.setAttribute("id_usuario", u.getId());
            sesion.setAttribute("nombreUsuario", u.getNombre());

            System.out.println("LOGIN OK: email=" + u.getEmail() + " id=" + u.getId());
            resp.sendRedirect("index.jsp");
        } else {
            System.out.println("LOGIN FALLIDO para email=" + email);
            resp.sendRedirect("Login.jsp?error=1");
        }
    }
}
