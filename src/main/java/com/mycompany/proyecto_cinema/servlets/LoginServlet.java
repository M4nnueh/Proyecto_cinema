package com.mycompany.proyecto_cinema.servlets;

import com.mycompany.proyecto_cinema.DAO.UsuarioDAO;
import com.mycompany.proyecto_cinema.model.Usuario;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;


public class LoginServlet extends HttpServlet {
@Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

    String email = req.getParameter("correo");
    String clave = req.getParameter("clave");
    
    UsuarioDAO dao = new UsuarioDAO();
    Usuario u = dao.login(email, clave);

    if(u != null){
        // aquí obtenemos el nombre
        String nombreUsuario = dao.getNombreByEmail(email);

        HttpSession sesion = req.getSession();
        sesion.setAttribute("usuario", nombreUsuario);

        System.out.println("Login Exitoso");
        resp.sendRedirect("index.jsp");
    } else {
        resp.sendRedirect("Login.jsp?error=1");
        System.out.println("Login Fallido" );
    }
}
}