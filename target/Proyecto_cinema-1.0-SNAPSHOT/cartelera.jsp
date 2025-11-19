<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.mycompany.proyecto_cinema.model.pelicula"%>
<%@page import="com.mycompany.proyecto_cinema.DAO.PeliculaDAO"%>
<%@ page import="com.mycompany.proyecto_cinema.model.Usuario" %>


<%
    PeliculaDAO dao = new PeliculaDAO();
    List<pelicula> peliculas = dao.listar();

    List<pelicula> enCartelera = new ArrayList<>();
    List<pelicula> proximamente = new ArrayList<>();

    for (pelicula p : peliculas) {
        if ("EN_CARTELERA".equalsIgnoreCase(p.getEstado())) {
            enCartelera.add(p);
        } else {
            proximamente.add(p);
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>MovieSpot - Cartelera</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <link rel="stylesheet" href="assets/css/stilitos-base.css">
        <link rel="stylesheet" href="assets/css/styles-cartelera.css">
        <link rel="stylesheet" href="assets/css/styles-home.css">
    </head>
    <body>
        <%
            HttpSession ses = request.getSession(false);
            String nombreUsuario = null;

            if (ses != null && ses.getAttribute("usuario") != null) {
                nombreUsuario = (String) ses.getAttribute("usuario");
            }
        %>

        <header class="header py-3">
            <div class="container d-flex justify-content-between align-items-center">
                <a href="index.jsp" class="header__logo"><span>Movie</span>Spot</a>

                <nav>
                    <ul class="nav__list d-flex list-unstyled m-0">
                        <li><a href="cartelera.jsp" class="nav__link active">Cartelera</a></li>
                        <li><a href="noticias.jsp" class="nav__link">Noticias</a></li>
                        <li><a href="#" class="nav__link">Cines</a></li>
                    </ul>
                </nav>

                <div class="user-actions">
                    <% if (nombreUsuario != null) {%>
                    <span style="color:white;">Hola, <%= nombreUsuario%>!</span>
                    <a href="Logout.jsp" class="btn-login">Cerrar Sesión</a>
                    <% } else { %>
                    <a href="Login.jsp" class="btn-login">Iniciar Sesión <i class="bi bi-person"></i></a>
                        <% } %>
                </div>
            </div>
        </header>


        <main class="container py-5">

            <!-- EN CARTELERA -->
            <h2 class="mb-4">🎬 En Cartelera</h2>
            <div class="row g-4">
                <% for (pelicula p : enCartelera) {%>
                <div class="col-6 col-md-4 col-lg-3">
                    <a href="pelicula.jsp?id=<%= p.getId()%>" class="movie-link">
                        <div class="movie">
                            <img src="<%= p.getImagen()%>" alt="<%= p.getTitulo()%>" class="movie__poster">
                            <div class="movie__info">
                                <h3 class="movie__title"><%= p.getTitulo()%></h3>
                                <p><strong>Género:</strong> <%= p.getGenero()%></p>
                                <span class="badge bg-secondary"><%= p.getClasificacion()%></span>
                                <span class="badge bg-dark"><%= p.getDuracion()%> Min</span>
                            </div>
                        </div>
                    </a>
                </div>
                <% } %>
            </div>

            <hr class="my-5">

            <!-- PRÓXIMAMENTE -->
            <h2 class="mb-4">🚧 Próximos Estrenos</h2>
            <div class="row g-4">
                <% for (pelicula p : proximamente) {%>
                <div class="col-6 col-md-4 col-lg-3">
                    <a href="pelicula.jsp?id=<%= p.getId()%>" class="movie-link">
                        <div class="movie">
                            <img src="<%= p.getImagen()%>" alt="<%= p.getTitulo()%>" class="movie__poster">
                            <div class="movie__info">
                                <h3 class="movie__title"><%= p.getTitulo()%></h3>
                                <p><strong>Género:</strong> <%= p.getGenero()%></p>
                                <span class="badge bg-secondary"><%= p.getClasificacion()%></span>
                                <span class="badge bg-dark"><%= p.getDuracion()%> Min</span>
                            </div>
                        </div>
                    </a>
                </div>
                <% }%>
            </div>

        </main>
        <!-- FOOTER -->
        <footer class="footer bg-dark text-light pt-5">
            <div class="container">
                <div class="row gy-4">
                    <!-- MovieSpot -->
                    <div class="col-12 col-md-3">
                        <h5>MovieSpot</h5>
                        <p>La mejor experiencia de cine, ahora más cerca de ti.</p>
                    </div>

                    <!-- Enlaces Rápidos -->
                    <div class="col-6 col-md-3">
                        <h5>Enlaces Rápidos</h5>
                        <ul class="list-unstyled">
                            <li><a href="#cartelera" class="text-light text-decoration-none">Cartelera</a></li>
                            <li><a href="#estrenos" class="text-light text-decoration-none">Próximos Estrenos</a></li>
                            <li><a href="#combos" class="text-light text-decoration-none">Combos</a></li>
                            <li><a href="#news" class="text-light text-decoration-none">Noticias</a></li>
                        </ul>
                    </div>

                    <!-- Soporte -->
                    <div class="col-6 col-md-3">
                        <h5>Soporte</h5>
                        <ul class="list-unstyled">
                            <li><a href="#" class="text-light text-decoration-none">Contáctanos</a></li>
                            <li><a href="#" class="text-light text-decoration-none">Preguntas Frecuentes</a></li>
                            <li><a href="#" class="text-light text-decoration-none">Términos y Condiciones</a></li>
                            <li><a href="#" class="text-light text-decoration-none">Política de Privacidad</a></li>
                        </ul>
                    </div>

                    <!-- Redes Sociales -->
                    <div class="col-12 col-md-3">
                        <h5>Síguenos</h5>
                        <div class="d-flex gap-2">
                            <a href="#" class="text-light fs-5"><i class="bi bi-facebook"></i></a>
                            <a href="#" class="text-light fs-5"><i class="bi bi-twitter"></i></a>
                            <a href="#" class="text-light fs-5"><i class="bi bi-instagram"></i></a>
                        </div>
                    </div>
                </div>

                <div class="footer__bottom text-center mt-4 pb-3 border-top border-secondary">
                    &copy; 2025 MovieSpot. Todos los derechos reservados.
                </div>
            </div>
        </footer>
    </body>
</html>

