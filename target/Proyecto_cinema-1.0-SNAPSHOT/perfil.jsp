<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.mycompany.proyecto_cinema.model.Usuario"%>
<%@page import="com.mycompany.proyecto_cinema.model.Ticket"%>
<%@page import="com.mycompany.proyecto_cinema.DAO.TicketDAO"%>
<%@page import="com.mycompany.proyecto_cinema.DAO.FuncionDAO"%>
<%@page import="com.mycompany.proyecto_cinema.model.Funcion"%>
<%@page import="com.mycompany.proyecto_cinema.DAO.PeliculaDAO"%>
<%@page import="com.mycompany.proyecto_cinema.model.pelicula"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mi Perfil | MovieSpot</title>
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <link rel="stylesheet" href="assets/css/stilitos-base.css">
    <link rel="stylesheet" href="assets/css/styles-perfil.css">
</head>
<body>
<%
    // Obtener sesión
    HttpSession ses = request.getSession(false);
    Usuario usuario = null;
    String nombreUsuario = null;

    if (ses != null && ses.getAttribute("usuarioCompleto") != null) {
        usuario = (Usuario) ses.getAttribute("usuarioCompleto");
        nombreUsuario = usuario.getNombre();
    } else {
        response.sendRedirect("Login.jsp?error=Debe iniciar sesión");
        return;
    }

    // Obtener tickets del usuario
    TicketDAO tdao = new TicketDAO();
    List<Ticket> tickets = tdao.getTicketsPorUsuario(usuario.getId());

    FuncionDAO fdao = new FuncionDAO();
    PeliculaDAO pdao = new PeliculaDAO();
%>

<header class="header py-3">
        <div class="container d-flex justify-content-between align-items-center">
            <a href="index.jsp" class="header__logo"><span>Movie</span>Spot</a>

            <nav>
                <ul class="nav__list d-flex list-unstyled m-0">
                    <li><a href="cartelera.jsp" class="nav__link">Cartelera</a></li>
                    <li><a href="noticias.jsp" class="nav__link">Noticias</a></li>
                    <li><a href="#" class="nav__link">Cines</a></li>
                </ul>
            </nav>

            <div class="user-actions">
                <% if (nombreUsuario != null) { %>
                    <span style="color:white;">Hola, <%= nombreUsuario %>!</span>
                    <a href="perfil.jsp" class="btn-login">Mi Perfil</a>
                    <a href="Logout.jsp" class="btn-login">Cerrar Sesión</a>
                <% } else { %>
                    <a href="Login.jsp" class="btn-login">Iniciar Sesión <i class="bi bi-person"></i></a>
                <% } %>
            </div>
        </div>
    </header>


<main class="container profile-container">
    <div class="profile-card">
        <h2 class="profile-title">Mi Perfil</h2>

        <form class="profile-form">
            <label>Nombre Completo</label>
            <input type="text" name="nombre" value="<%= usuario.getNombre() %>">

            <label>Correo Electrónico</label>
            <input type="email" name="email" value="<%= usuario.getEmail() %>">

            <label>Cambiar Contraseña</label>
            <input type="password" name="password" placeholder="Nueva contraseña">

            <button class="btn btn-primary">Actualizar Perfil</button>
        </form>

        <div class="historial">
            <h3>Historial de Compras</h3>
            <ul class="historial-list">
            <%
                if (tickets != null && !tickets.isEmpty()) {
                    for (Ticket t : tickets) {
                        Funcion f = fdao.getById(t.getIdFuncion());
                        pelicula p = null;
                        String fecha = "Fecha desconocida";
                        String sala = "Sala desconocida";

                        if (f != null) {
                            p = pdao.getPelicula(f.getIdPelicula());
                            fecha = f.getFecha() != null ? f.getFecha().toString() : fecha;
                            sala = f.getIdSala() != 0 ? String.valueOf(f.getIdSala()) : sala;
                        }
            %>
                <li class="ticket-item">
                    <span class="ticket-title"><%= (p != null ? p.getTitulo() : "Película desconocida") %></span>
                    <span class="ticket-info">Fecha: <%= fecha %> | Sala: <%= sala %> | Boleta ID: <%= t.getId() %> | Precio: $<%= t.getPrecio() %></span>
                </li>
            <%
                    }
                } else {
            %>
                <li>No tienes tickets comprados.</li>
            <%
                }
            %>
            </ul>
        </div>
    </div>
            
</main>
<footer class="footer">
    <div class="container">
        <div class="footer__content" style="display: flex; flex-wrap: wrap; justify-content: space-between; gap: 2rem;">
            
            <!-- MovieSpot -->
            <div class="footer__section" style="flex:1; min-width: 200px;">
                <h3>MovieSpot</h3>
                <p>La mejor experiencia de cine, ahora más cerca de ti.</p>
            </div>

            <!-- Enlaces Rápidos -->
            <div class="footer__section" style="flex:1; min-width: 200px;">
                <h3>Enlaces Rápidos</h3>
                <ul class="footer__links">
                    <li><a href="#cartelera">Cartelera</a></li>
                    <li><a href="#estrenos">Próximos Estrenos</a></li>
                    <li><a href="#combos">Combos</a></li>
                    <li><a href="#news">Noticias</a></li>
                </ul>
            </div>

            <!-- Soporte -->
            <div class="footer__section" style="flex:1; min-width: 200px;">
                <h3>Soporte</h3>
                <ul class="footer__links">
                    <li><a href="#">Contáctanos</a></li>
                    <li><a href="#">Preguntas Frecuentes</a></li>
                    <li><a href="#">Términos y Condiciones</a></li>
                    <li><a href="#">Política de Privacidad</a></li>
                </ul>
            </div>

            <!-- Redes Sociales -->
            <div class="footer__section" style="flex:1; min-width: 200px;">
                <h3>Síguenos</h3>
                <div class="footer__social" style="display: flex; gap: 15px; font-size: 1.2rem;">
                    <a href="#" class="bi bi-facebook"></a>
                    <a href="#" class="bi bi-twitter-x"></a>
                    <a href="#" class="bi bi-instagram"></a>
                </div>
            </div>

        </div>

        <div class="footer__bottom">
            &copy; 2025 MovieSpot. Todos los derechos reservados.
        </div>
    </div>
</footer>


</body>
</html>
