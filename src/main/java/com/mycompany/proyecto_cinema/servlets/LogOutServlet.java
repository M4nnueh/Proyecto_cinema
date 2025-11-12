package com.mycompany.proyecto_cinema.servlets;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;


public class LogOutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        req.getSession().invalidate();
        resp.sendRedirect("Login.jsp");
    }
}
