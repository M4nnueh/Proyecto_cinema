package com.mycompany.proyecto_cinema.servlets;

import com.mycompany.proyecto_cinema.DAO.TicketDAO;
import com.mycompany.proyecto_cinema.DAO.UsuarioDAO;
import com.mycompany.proyecto_cinema.model.Ticket;
import com.mycompany.proyecto_cinema.model.Usuario;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;



public class ProcesarCompraServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // ----------------------------------
        // VALIDAR SESIÓN
        // ----------------------------------
        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("usuarioCompleto") == null) {
            resp.sendRedirect("Login.jsp?error=Debe iniciar sesión");
            return;
        }

        Usuario usuario = (Usuario) session.getAttribute("usuarioCompleto");
        int idUsuario = usuario.getId();      // ← ESTE ES EL ID REAL DEL USUARIO

        // ----------------------------------
        // VALIDAR PARÁMETROS QUE LLEGAN DEL FORM
        // ----------------------------------
        try {
            int idFuncion = Integer.parseInt(req.getParameter("id_funcion"));
            int idAsiento = Integer.parseInt(req.getParameter("id_asiento"));
            int idPago = Integer.parseInt(req.getParameter("id_metodo_pago"));

            BigDecimal precio = new BigDecimal("15000.00");

            TicketDAO tdao = new TicketDAO();

            // ¿El asiento ya está comprado?
            if (tdao.asientoOcupado(idFuncion, idAsiento)) {
                resp.sendRedirect("ErrorCompra.jsp?msg=El asiento ya está ocupado");
                return;
            }

            // Crear el ticket como objeto
            Ticket ticket = new Ticket(
                    idFuncion,
                    idAsiento,
                    idUsuario,
                    idPago,
                    precio
            );

            // Guardar y obtener el id AUTOGENERADO por PostgreSQL
            int nuevoIdTicket = tdao.crearTicketYRetornarID(ticket);

            if (nuevoIdTicket > 0) {
                resp.sendRedirect("CompraExitosa.jsp?id_ticket=" + nuevoIdTicket);
            } else {
                resp.sendRedirect("ErrorCompra.jsp?msg=No se pudo generar el ticket");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("ErrorCompra.jsp?msg=Parámetros inválidos");
        }
    }
}
