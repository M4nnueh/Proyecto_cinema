<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.mycompany.proyecto_cinema.model.Usuario" %>
<%@ page import="com.mycompany.proyecto_cinema.model.pelicula" %>
<%@ page import="com.mycompany.proyecto_cinema.DAO.PeliculaDAO" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="description" content="MovieSpot - Las mejores películas en cartelera y próximos estrenos">
    <meta name="robots" content="index, follow">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MovieSpot - Películas en cartelera</title>

    <!-- Bootstrap y iconos -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <!-- Tus dos archivos CSS (reemplaza por las versiones mejoradas que te di antes) -->
    <link rel="stylesheet" href="assets/css/stilitos-base.css">
    

    <style>
      /* Pequeños ajustes accesibles por si falta algo en tus CSS */
      .visually-hidden {
        position: absolute !important;
        height: 1px; width: 1px;
        overflow: hidden;
        clip: rect(1px, 1px, 1px, 1px);
        white-space: nowrap;
        border: 0;
        padding: 0;
        margin: -1px;
      }
      .skip-link {
        position: absolute;
        left: -999px;
        top: auto;
        width: 1px;
        height: 1px;
        overflow: hidden;
        z-index: 100;
      }
      .skip-link:focus {
        left: 10px;
        top: 10px;
        width: auto;
        height: auto;
        padding: 8px 12px;
        background: #000;
        color: #fff;
        border-radius: 4px;
        text-decoration: none;
      }
    </style>
</head>

<body>

    <%-- =========================
         SESIÓN
         ========================== --%>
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

    <!-- Enlace para saltar al contenido (mejora accesibilidad teclado/lectores) -->
    <a href="#main-content" class="skip-link">Saltar al contenido</a>

    <!-- =====================================
            HEADER (banner / navegación)
    ====================================== -->
    <header class="header py-3" role="banner" aria-label="Encabezado principal">
        <div class="container d-flex justify-content-between align-items-center header__inner">
            <a href="index.jsp" class="header__logo" aria-label="Ir a inicio"><span>Movie</span>Spot</a>

            <nav role="navigation" aria-label="Navegación principal">
                <ul class="nav__list d-flex list-unstyled m-0">
                    <li><a href="cartelera.jsp" class="nav__link">Cartelera</a></li>
                    <li><a href="noticias.jsp" class="nav__link">Noticias</a></li>
                    <li><a href="#" class="nav__link">Cines</a></li>
                </ul>
            </nav>

            <div class="user-actions" aria-live="polite">
                <% if (nombreUsuario != null) { %>
                    <span class="me-2" style="color:white;">Hola, <%= nombreUsuario %>!</span>
                    <a href="perfil.jsp" class="btn-login" aria-label="Ir a mi perfil">Mi Perfil</a>
                    <a href="Logout.jsp" class="btn-login" aria-label="Cerrar sesión">Cerrar Sesión</a>
                <% } else { %>
                    <a href="Login.jsp" class="btn-login" aria-label="Iniciar sesión">Iniciar Sesión <i class="bi bi-person" aria-hidden="true"></i></a>
                <% } %>
            </div>
        </div>
    </header>

    <!-- =====================================
            SLIDER / BANNER (solo decorativo, rol img con alt)
    ====================================== -->
    <section class="container-carousel" aria-label="Galería principal">
        <div class="slider-wrapper">
            <div class="slider" role="list">
                <figure id="slide-1" role="listitem" class="m-0">
                    <img src="assets/images/conjuro.jpg" alt="Banner promocional de películas - imagen decorativa" />
                </figure>
            </div>

            <div class="slider-nav" aria-hidden="true">
                <a href="#slide-1" class="visually-hidden">Ir a banner 1</a>
            </div>
        </div>
    </section>

    <!-- MAIN -->
    <main id="main-content" class="main" role="main" tabindex="-1">

        <!-- Estreno destacado (si quieres más tarde puedes hacerlo dinámico con DAO) -->
        <section class="section" aria-labelledby="estreno-title" role="region">
            <div class="container">
                <div class="static-featured" role="group" aria-labelledby="estreno-title" aria-describedby="estreno-desc">
                    <div>
                        <h3 id="estreno-title">Estreno de la Semana</h3>
                        <p id="estreno-desc">No te pierdas esta semana: <strong>ChainsawMan - El arco de Reze</strong></p>

                        <a href="pelicula.jsp?id=1" class="btn-primary" aria-label="Comprar boletas para ChainsawMan - El arco de Reze">
                            Comprar Boletas
                        </a>
                    </div>
                </div>
            </div>
        </section>

        <!-- ===========================
            PELÍCULAS EN CARTELERA
        ============================ -->
        <section id="cartelera" class="section" aria-labelledby="cartelera-title">
            <div class="container">
                <h2 id="cartelera-title" class="section__title">Películas en cartelera</h2>

                <div class="row" role="list">
                    <% for (pelicula p : peliculasCartelera) { %>
                        <article class="col-6 col-md-4 col-lg-3 mb-3" role="listitem" aria-labelledby="movie-title-<%=p.getId()%>">
                            <a href="pelicula.jsp?id=<%= p.getId() %>" class="movie-link" aria-label="Ver detalles de <%= p.getTitulo() %>">
                                <div class="movie" role="group">
                                    <img src="assets/images/<%= p.getImagen() %>" alt="Portada de la película <%= p.getTitulo() %>" class="movie__poster">

                                    <div class="movie__info">
                                        <h3 id="movie-title-<%=p.getId()%>" class="movie__title"><%= p.getTitulo() %></h3>
                                        <p><strong>Estreno:</strong> <%= p.getEstreno() %></p>
                                        <p><strong>Género:</strong> <%= p.getGenero() %></p>
                                        <span class="badge bg-secondary" aria-label="Clasificación: <%= p.getClasificacion() %>"><%= p.getClasificacion() %></span>
                                        <span class="badge bg-dark" aria-label="Duración: <%= p.getDuracion() %> minutos"><%= p.getDuracion() %> Min</span>
                                    </div>
                                </div>
                            </a>
                        </article>
                    <% } %>
                </div>
            </div>
        </section>

        <!-- ===========================
            PRÓXIMOS ESTRENOS
        ============================ -->
        <section id="estrenos" class="section" aria-labelledby="estrenos-title">
            <div class="container">
                <h2 id="estrenos-title" class="section__title">Próximos Estrenos</h2>

                <div class="row" role="list">
                    <% for (pelicula p : peliculasProximamente) { %>
                    <article class="col-6 col-md-4 col-lg-3 mb-3" role="listitem" aria-labelledby="coming-title-<%=p.getId()%>">
                            <a href="pelicula.jsp?id=<%= p.getId() %>" class="movie-link" aria-label="Ver detalles de <%= p.getTitulo() %>">
                                <div class="movie" role="group">
                                    <img src="assets/images/<%= p.getImagen() %>" 
                                         alt="Portada de la película <%= p.getTitulo() %>" 
                                         class="movie__poster">

                                    <div class="movie__info">
                                        <h3 id="coming-title-<%=p.getId()%>" class="movie__title"><%= p.getTitulo() %></h3>
                                        <p><strong>Estreno:</strong> <%= p.getEstreno() %></p>
                                        <p><strong>Género:</strong> <%= p.getGenero() %></p>

                                        <span class="badge bg-warning text-dark" aria-hidden="false">Próximamente</span>
                                        <span class="badge bg-dark" aria-label="Duración: <%= p.getDuracion() %> minutos"><%= p.getDuracion() %> Min</span>
                                    </div>
                                </div>
                            </a>
                        </article>
                    <% } %>
                </div>
            </div>
        </section>

        <!-- ===========================
            COMBOS
        ============================ -->
        <section id="combos" class="combo-section" aria-labelledby="combos-title">
            <div class="container">
                <h2 id="combos-title" class="section__title">Combos de Comida</h2>
                <div class="row">
                    <div class="col-6 col-lg-3">
                        <div class="combo-card" role="group" aria-label="Combo Clásico">
                            <img src="assets/images/combo.jpg" alt="Combo Clásico - Crispetas y bebida">
                            <div class="combo-card__info">
                                <h3 class="combo-card__title">Combo Clásico</h3>
                                <p class="combo-card__desc">Crispetas + Gaseosa + Chocolate</p>
                                <p class="combo-card__price">$25.000</p>
                            </div>
                        </div>
                    </div>

                    <div class="col-6 col-lg-3">
                        <div class="combo-card" role="group" aria-label="Combo Dúo">
                            <img src="assets/images/combo.jpg" alt="Combo Dúo - 2 crispetas y 2 gaseosas">
                            <div class="combo-card__info">
                                <h3 class="combo-card__title">Combo Dúo</h3>
                                <p class="combo-card__desc">2 Crispetas medianas + 2 Gaseosas</p>
                                <p class="combo-card__price">$38.000</p>
                            </div>
                        </div>
                    </div>

                    <div class="col-6 col-lg-3">
                        <div class="combo-card" role="group" aria-label="Combo Premium">
                            <img src="assets/images/combo.jpg" alt="Combo Premium - Nachos y bebida">
                            <div class="combo-card__info">
                                <h3 class="combo-card__title">Combo Premium</h3>
                                <p class="combo-card__desc">Crispetas grandes + Nachos + Gaseosa</p>
                                <p class="combo-card__price">$45.000</p>
                            </div>
                        </div>
                    </div>

                    <div class="col-6 col-lg-3">
                        <div class="combo-card" role="group" aria-label="Combo Familiar">
                            <img src="assets/images/combo.jpg" alt="Combo Familiar - gran combo para familia">
                            <div class="combo-card__info">
                                <h3 class="combo-card__title">Combo Familiar</h3>
                                <p class="combo-card__desc">4 Crispetas + 4 Gaseosas + 2 Hot Dogs</p>
                                <p class="combo-card__price">$65.000</p>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </section>

        <!-- ===========================
            NOTICIAS
        ============================ -->
        <section id="news" class="news-section" aria-labelledby="news-title">
            <div class="container">
                <h2 id="news-title" class="section__title">Noticias del Cine</h2>

                <div class="row">
                    <article class="col-12 col-md-4" role="article">
                        <div class="news-card" role="group">
                            <img src="assets/images/noticias.jpeg" alt="Imagen noticia: récords de taquilla" class="news-card__image">
                            <div class="news-card__content">
                                <h3 class="news-card__title">Nuevo estreno rompe récords en taquilla</h3>
                                <p class="news-card__excerpt">La última superproducción de Hollywood ha superado todas las expectativas en su primer fin de semana.</p>
                                <a href="#" class="news-card__link">Leer más →</a>
                            </div>
                        </div>
                    </article>

                    <article class="col-12 col-md-4" role="article">
                        <div class="news-card" role="group">
                            <img src="assets/images/noticias.jpeg" alt="Imagen noticia: festival internacional" class="news-card__image">
                            <div class="news-card__content">
                                <h3 class="news-card__title">Festival internacional de cine</h3>
                                <p class="news-card__excerpt">Se anunciaron las películas que competirán en el prestigioso festival.</p>
                                <a href="#" class="news-card__link">Leer más →</a>
                            </div>
                        </div>
                    </article>

                    <article class="col-12 col-md-4" role="article">
                        <div class="news-card" role="group">
                            <img src="assets/images/noticias.jpeg" alt="Imagen noticia: actor premiado" class="news-card__image">
                            <div class="news-card__content">
                                <h3 class="news-card__title">Actor reconocido recibe premio especial</h3>
                                <p class="news-card__excerpt">Homenaje a uno de los actores más influyentes.</p>
                                <a href="#" class="news-card__link">Leer más →</a>
                            </div>
                        </div>
                    </article>
                </div>
            </div>
        </section>

    </main>

    <!-- =====================================
                FOOTER
    ====================================== -->
    <footer class="footer" role="contentinfo">
        <div class="container">

            <div class="row footer__content">

                <div class="col-md-3 footer__section">
                    <h3>MovieSpot</h3>
                    <p>La mejor experiencia de cine, ahora más cerca de ti.</p>
                </div>

                <div class="col-md-3 footer__section">
                    <h3>Enlaces Rápidos</h3>
                    <ul class="footer__links">
                        <li><a href="#cartelera">Cartelera</a></li>
                        <li><a href="#estrenos">Próximos Estrenos</a></li>
                        <li><a href="#combos">Combos</a></li>
                        <li><a href="#news">Noticias</a></li>
                    </ul>
                </div>

                <div class="col-md-3 footer__section">
                    <h3>Soporte</h3>
                    <ul class="footer__links">
                        <li><a href="#">Contáctanos</a></li>
                        <li><a href="#">Preguntas Frecuentes</a></li>
                        <li><a href="#">Términos y Condiciones</a></li>
                        <li><a href="#">Política de Privacidad</a></li>
                    </ul>
                </div>

                <div class="col-md-3 footer__section">
                    <h3>Síguenos</h3>
                    <div class="footer__social">
                        <a href="#" class="bi bi-facebook" aria-label="Facebook"></a>
                        <a href="#" class="bi bi-twitter-x" aria-label="Twitter"></a>
                        <a href="#" class="bi bi-instagram" aria-label="Instagram"></a>
                    </div>
                </div>

            </div>

            <div class="footer__bottom">
                &copy; 2025 MovieSpot. Todos los derechos reservados.
            </div>

        </div>
    </footer>

    <!-- Opcional: script de bootstrap (si lo usas) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" defer></script>
</body>

</html>
