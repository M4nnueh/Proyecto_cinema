<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.mycompany.proyecto_cinema.model.pelicula"%>
<%@page import="com.mycompany.proyecto_cinema.model.Funcion"%>
<%@page import="com.mycompany.proyecto_cinema.DAO.PeliculaDAO"%>
<%@page import="com.mycompany.proyecto_cinema.DAO.FuncionDAO"%>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    PeliculaDAO pdao = new PeliculaDAO();
    pelicula p = pdao.getPelicula(id);

    if (p == null) {
        out.print("<div style='padding:40px; text-align:center'><h2>Error: Película no encontrada</h2></div>");
        return;
    }

    FuncionDAO fdao = new FuncionDAO();
    List<Funcion> funciones = fdao.getFuncionesByPelicula(id);
%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title><%= p.getTitulo()%> - MovieSpot</title>

        <!-- CSS Base -->
        <link rel="stylesheet" href="assets/css/stilitos-base.css">

        <link rel="stylesheet" href="assets/css/styles-pelicula.css">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    </head>
    <body>

        <!-- ===== HEADER ===== -->
        <%-- SESIÓN --%>
        <%
            HttpSession ses = request.getSession(false);
            String nombreUsuario = null;

            if (ses != null && ses.getAttribute("usuario") != null) {
                nombreUsuario = (String) ses.getAttribute("usuario");
            }
        %>

        <%-- CONSULTA A LA BD --%>
        <%
            PeliculaDAO dao = new PeliculaDAO();
            List<pelicula> peliculasCartelera = dao.listarPorEstado("EN_CARTELERA");
            List<pelicula> peliculasProximamente = dao.listarPorEstado("PROXIMAMENTE");
        %>

        <!-- =====================================
                HEADER
        ====================================== -->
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
                    <% if (nombreUsuario != null) {%>
                    <span style="color:white;">Hola, <%= nombreUsuario%>!</span>
                    <a href="perfil.jsp" class="btn-login">Mi Perfil</a>
                    <a href="Logout.jsp" class="btn-login">Cerrar Sesión</a>
                    <% } else { %>
                    <a href="Login.jsp" class="btn-login">Iniciar Sesión <i class="bi bi-person"></i></a>
                        <% }%>
                </div>
            </div>
        </header>

        <!-- ===== CONTENIDO ===== -->
        <main class="container py-5">

            <div class="movie-detail-card shadow-sm p-4 rounded">

                <div class="row g-4">

                    <!-- Poster -->
                    <div class="col-md-4">
                        <img src="assets/images/<%= p.getImagen()%>" alt="<%= p.getTitulo()%>" class="movie-cover">
                    </div>

                    <!-- Información -->
                    <div class="col-md-8">
                        <h1 class="movie-title mb-3"><%= p.getTitulo()%></h1>

                        <p class="movie-sinopsis mb-4"><%= p.getSinopsis()%></p>

                        <div class="movie-info">
                            <p><strong>🎭 Género:</strong> <%= p.getGenero()%></p>
                            <p><strong>⏳ Duración:</strong> <%= p.getDuracion()%> min</p>
                            <p><strong>🔞 Clasificación:</strong> <%= p.getClasificacion()%></p>
                            <p><strong>🎬 Director:</strong> <%= p.getDirector()%></p>
                            <p><strong>📅 Estreno:</strong> <%= p.getEstreno()%></p>
                            <p><strong>📢 Estado:</strong>
                                <span class="badge bg-primary p-2"><%= p.getEstado()%></span>
                            </p>
                        </div>
                    </div>

                </div>

                <!-- Horarios -->
                <section class="mt-5">
                    <h2 class="section__title">Horarios disponibles</h2>

                    <% if (funciones.isEmpty()) { %>
                    <div class="alert alert-danger text-center">
                        No hay funciones disponibles actualmente para esta película.
                    </div>
                    <% } else { %>
                    <div class="funciones-row">
                        <% for (Funcion f : funciones) {%>
                        <div class="funcion-card shadow-sm p-3 rounded">

                            <h5 class="mb-2">Sala: <%= f.getIdSala()%></h5>
                            <p class="mb-1">📅 Fecha: <%= f.getFecha()%></p>
                            <p class="mb-1">⏰ Hora: <%= f.getHora()%></p>
                            <p class="mb-1">🗣 Idioma: <%= f.getIdioma()%></p>
                            <p class="mb-2">🎞 Formato: <%= f.getFormato()%></p>

                            <% if (nombreUsuario == null) {%>
                            <a href="Login.jsp?redirect=pelicula.jsp?id=<%= p.getId()%>"
                               class="btn btn-warning w-100">Inicia sesión para comprar</a>
                            <% } else {%>
                            <a href="ComprarTicket.jsp?id_funcion=<%= f.getId()%>"
                               class="btn btn-primary w-100">Comprar boleto</a>
                            <% } %>

                        </div>
                        <% } %>
                    </div>
                    <% }%>
                </section>

            </div>

        </main>

        <!-- ===== FOOTER ===== -->
        <footer class="footer mt-5">
            <div class="container footer-flex">
                <div class="footer__section">
                    <h3>MovieSpot</h3>
                    <p>La mejor experiencia de cine, ahora más cerca de ti.</p>
                </div>

                <div class="footer__section">
                    <h3>Enlaces Rápidos</h3>
                    <ul class="footer__links">
                        <li><a href="#cartelera">Cartelera</a></li>
                        <li><a href="#estrenos">Próximos Estrenos</a></li>
                        <li><a href="#combos">Combos</a></li>
                        <li><a href="#news">Noticias</a></li>
                    </ul>
                </div>

                <div class="footer__section">
                    <h3>Soporte</h3>
                    <ul class="footer__links">
                        <li><a href="#">Contáctanos</a></li>
                        <li><a href="#">Preguntas Frecuentes</a></li>
                        <li><a href="#">Términos y Condiciones</a></li>
                        <li><a href="#">Política de Privacidad</a></li>
                    </ul>
                </div>

                <div class="footer__section">
                    <h3>Síguenos</h3>
                    <div class="footer__social d-flex gap-3">
                        <a href="#" class="bi bi-facebook"></a>
                        <a href="#" class="bi bi-twitter-x"></a>
                        <a href="#" class="bi bi-instagram"></a>
                    </div>
                </div>
            </div>
            <div class="footer__bottom text-center mt-4">
                &copy; 2025 MovieSpot. Todos los derechos reservados.
            </div>
        </footer>

    </body>
</html>
