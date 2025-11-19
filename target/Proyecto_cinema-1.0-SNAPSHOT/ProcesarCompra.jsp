<%@ page import="com.mycompany.proyecto_cinema.DAO.TicketDAO" %>
<%@ page import="com.mycompany.proyecto_cinema.model.Ticket" %>
<%@ page import="java.math.BigDecimal" %>

<%
    // ===============================
    // VALIDAR SESIÓN
    // ===============================
    if (session == null || session.getAttribute("usuario") == null) {
        response.sendRedirect("Login.jsp?error=Debe iniciar sesión");
        return;
    }

    int idUsuario = (int) session.getAttribute("usuario");

    // ===============================
    // VALIDAR PARÁMETROS
    // ===============================
    String sIdFuncion = request.getParameter("idFuncion");
    String sIdAsiento = request.getParameter("idAsiento");
    String sMetodo = request.getParameter("metodo");

    if (sIdFuncion == null || sIdAsiento == null || sMetodo == null) {
        out.println("<h2>Error: faltan parámetros para procesar la compra.</h2>");
        return;
    }

    int idFuncion = Integer.parseInt(sIdFuncion);
    int idAsiento = Integer.parseInt(sIdAsiento);
    int metodo = Integer.parseInt(sMetodo);

    BigDecimal precio = new BigDecimal("15000"); // precio fijo, puedes cambiarlo

    // ===============================
    // CREAR TICKET Y VERIFICAR ASIENTO
    // ===============================
    TicketDAO dao = new TicketDAO();
    boolean ok = false;

    if (dao.asientoOcupado(idFuncion, idAsiento)) {
        out.println("<h2>Error: El asiento ya está ocupado.</h2>");
    } else {
        Ticket ticket = new Ticket(idFuncion, idAsiento, idUsuario, metodo, precio);
        ok = dao.crearTicket(ticket);
    }
%>

<% if (ok) { %>
    <h2>Compra Exitosa</h2>
    <p>Su boleta ha sido registrada en la base de datos.</p>
    <a href="perfil.jsp">Ir al Perfil</a>
<% } else if (!ok && !dao.asientoOcupado(idFuncion, idAsiento)) { %>
    <h2>Error al procesar la compra</h2>
    <p>Ocurrió un error al registrar la compra en la base de datos.</p>
<% } %>
