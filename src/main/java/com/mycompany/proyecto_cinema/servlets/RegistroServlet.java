package com.mycompany.proyecto_cinema.servlets;

import com.mycompany.proyecto_cinema.DAO.UsuarioDAO;
import com.mycompany.proyecto_cinema.model.Usuario;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class RegistroServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String nombre = req.getParameter("nombre");
        String email = req.getParameter("email");
        String clave = req.getParameter("clave");

        Usuario u = new Usuario(nombre, email, clave);

        UsuarioDAO dao = new UsuarioDAO();

        if (dao.registrar(u)) {
            resp.sendRedirect(req.getContextPath() + "/Login.jsp");
        } else {
            resp.sendRedirect(req.getContextPath() + "/registro.jsp?msg=error");

        }
    }
}
