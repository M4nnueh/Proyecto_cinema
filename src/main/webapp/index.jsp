<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.mycompany.proyecto_cinema.model.Usuario" %>


<!DOCTYPE html>
<html lang="es">

    <head>
        <meta charset="UTF-8">
        <meta name="description" content="MovieSpot - Las mejores películas en cartelera y próximos estrenos">
        <meta name="robots" content="index, follow">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>MovieSpot - Películas en cartelera</title>

        <!-- BOOTSTRAP -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

        <!-- ESTILOS -->
        <link rel="stylesheet" href="assets/css/stilitos-base.css">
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
                        <li><a href="cartelera.jsp" class="nav__link">Cartelera</a></li>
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
                        <% }%>
                </div>
            </div>
        </header>



        <section class="container-carousel">
            <div class="slider-wrapper">
                <div class="slider">
                    <img id="slide-1" src="assets/images/imgBanner.jpg" alt="Banner"/>
                </div>
                <div class="slider-nav">
                    <a href="#slide-1"></a>
                    <a href="#slide-2"></a>
                    <a href="#slide-3"></a>
                    <a href="#slide-4"></a>
                </div>
            </div>

        </section>

        <main class="main">
            <section class="section">
                <div class="container">
                    <div class="static-featured">
                        <div>
                            <h3>Estreno de la Semana</h3>
                            <p>No te pierdas esta semana Chainsaw Man - la película: arco de Reze</p>
                            <a href="pelicula.jsp?id=1" class="btn-primary">Comprar Boletas</a>
                        </div>
                    </div>
                </div>
            </section>

            <section id="cartelera" class="section">
                <div class="container">
                    <h2 class="section__title">Películas en cartelera</h2>

                    <div class="row">

                        <!-- Película 1 -->
                        <div class="col-6 col-md-4 col-lg-3">
                            <a href="pelicula.jsp?id=1" class="movie-link">
                                <div class="movie">
                                    <img src="assets/images/img1.jpg" alt="Dunkerke" class="movie__poster">
                                    <div class="movie__info">
                                        <h3 class="movie__title">Dunkerke</h3>
                                        <p><strong>Estreno:</strong> 12-Abr-2024</p>
                                        <p><strong>Género:</strong> Acción, Guerra</p>
                                        <span class="badge bg-secondary">+12</span>
                                        <span class="badge bg-dark">110 Min</span>
                                    </div>
                                </div>
                            </a>
                        </div>

                        <!-- Película 2 -->
                        <div class="col-6 col-md-4 col-lg-3">
                            <a href="pelicula.jsp?id=2" class="movie-link">
                                <div class="movie">
                                    <img src="assets/images/img2.jpg" alt="Fight Club" class="movie__poster">
                                    <div class="movie__info">
                                        <h3 class="movie__title">Fight Club</h3>
                                        <p><strong>Estreno:</strong> 10-May-2025</p>
                                        <p><strong>Género:</strong> Acción, Psicológico</p>
                                        <span class="badge bg-secondary">+16</span>
                                        <span class="badge bg-dark">139 Min</span>
                                    </div>
                                </div>
                            </a>
                        </div>

                        <!-- Película 3 -->
                        <div class="col-6 col-md-4 col-lg-3">
                            <a href="pelicula.jsp?id=3" class="movie-link">
                                <div class="movie">
                                    <img src="assets/images/img3.jpg" alt="LA LA LAND" class="movie__poster">
                                    <div class="movie__info">
                                        <h3 class="movie__title">LA LA LAND</h3>
                                        <p><strong>Estreno:</strong> 05-Oct-2025</p>
                                        <p><strong>Género:</strong> Drama, Aventura</p>
                                        <span class="badge bg-secondary">+10</span>
                                        <span class="badge bg-dark">128 Min</span>
                                    </div>
                                </div>
                            </a>
                        </div>

                        <!-- Película 4 -->
                        <div class="col-6 col-md-4 col-lg-3">
                            <a href="pelicula.jsp?id=4" class="movie-link">
                                <div class="movie">
                                    <img src="assets/images/img4.jpg" alt="300" class="movie__poster">
                                    <div class="movie__info">
                                        <h3 class="movie__title">300</h3>
                                        <p><strong>Estreno:</strong> 30-Sep-2025</p>
                                        <p><strong>Género:</strong> Acción, Histórico</p>
                                        <span class="badge bg-secondary">+18</span>
                                        <span class="badge bg-dark">95 Min</span>
                                    </div>
                                </div>
                            </a>
                        </div>

                    </div>
                </div>
            </section>

            <section id="estrenos" class="section">
                <div class="container">
                    <h2 class="section__title">Próximos estrenos</h2>
                    <div class="row">
                        <div class="col-6 col-md-4 col-lg-3">
                            <div class="movie">
                                <img src="assets/images/img5.jpg" alt="Estreno 1" class="movie__poster">
                                <div class="movie__info">
                                    <h3 class="movie__title">ZombieLand</h3>
                                    <p class="movie__year">Disponible el 15/09/2025</p>
                                    <div class="movie__actions">
                                        <a href="#" class="movie__btn">Recordar</a>
                                        <a href="#" class="movie__btn">Trailer</a>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-6 col-md-4 col-lg-3">
                            <div class="movie">
                                <img src="assets/images/img7.jpg" alt="Estreno 2" class="movie__poster">
                                <div class="movie__info">
                                    <h3 class="movie__title">Flash</h3>
                                    <p class="movie__year">Disponible el 01/10/2025</p>
                                    <div class="movie__actions">
                                        <a href="#" class="movie__btn">Recordar</a>
                                        <a href="#" class="movie__btn">Trailer</a>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-6 col-md-4 col-lg-3">
                            <div class="movie">
                                <img src="assets/images/img8.jpg" alt="Estreno 3" class="movie__poster">
                                <div class="movie__info">
                                    <h3 class="movie__title">Indiana Jones 5</h3>
                                    <p class="movie__year">Disponible el 15/10/2025</p>
                                    <div class="movie__actions">
                                        <a href="#" class="movie__btn">Recordar</a>
                                        <a href="#" class="movie__btn">Trailer</a>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-6 col-md-4 col-lg-3">
                            <div class="movie">
                                <img src="assets/images/img9.jpeg" alt="Estreno 4" class="movie__poster">
                                <div class="movie__info">
                                    <h3 class="movie__title">Misión Imposible 7</h3>
                                    <p class="movie__year">Disponible el 30/10/2025</p>
                                    <div class="movie__actions">
                                        <a href="#" class="movie__btn">Recordar</a>
                                        <a href="#" class="movie__btn">Trailer</a>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </section>

            <section id="combos" class="combo-section">
                <div class="container">
                    <h2 class="section__title">Combos de Comida</h2>
                    <div class="row">
                        <div class="col-6 col-lg-3">
                            <div class="combo-card">
                                <img src="assets/images/combo.jpg" alt="Combo 1">
                                <div class="combo-card__info">
                                    <h3 class="combo-card__title">Combo Clásico</h3>
                                    <p class="combo-card__desc">Crispetas + Gaseosa + Chocolate</p>
                                    <p class="combo-card__price">$25.000</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-6 col-lg-3">
                            <div class="combo-card">
                                <img src="assets/images/combo.jpg" alt="Combo 2">
                                <div class="combo-card__info">
                                    <h3 class="combo-card__title">Combo Dúo</h3>
                                    <p class="combo-card__desc">2 Crispetas medianas + 2 Gaseosas</p>
                                    <p class="combo-card__price">$38.000</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-6 col-lg-3">
                            <div class="combo-card">
                                <img src="assets/images/combo.jpg" alt="Combo 3">
                                <div class="combo-card__info">
                                    <h3 class="combo-card__title">Combo Premium</h3>
                                    <p class="combo-card__desc">Crispetas grandes + Nachos + Gaseosa</p>
                                    <p class="combo-card__price">$45.000</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-6 col-lg-3">
                            <div class="combo-card">
                                <img src="assets/images/combo.jpg" alt="Combo 4">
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

            <section id="news" class="news-section">
                <div class="container">
                    <h2 class="section__title">Noticias del Cine</h2>
                    <div class="row">
                        <div class="col-12 col-md-4">
                            <article class="news-card">
                                <img src="assets/images/noticias.jpeg" alt="Noticia 1" class="news-card__image">
                                <div class="news-card__content">
                                    <h3 class="news-card__title">Nuevo estreno rompe récords en taquilla</h3>
                                    <p class="news-card__excerpt">La última superproducción de Hollywood ha superado todas las expectativas
                                        en su primer fin de semana.</p>
                                    <a href="#" class="news-card__link">Leer más →</a>
                                </div>
                            </article>
                        </div>

                        <div class="col-12 col-md-4">
                            <article class="news-card">
                                <img src="assets/images/noticias.jpeg" alt="Noticia 2" class="news-card__image">
                                <div class="news-card__content">
                                    <h3 class="news-card__title">Festival internacional de cine</h3>
                                    <p class="news-card__excerpt">Se anunciaron las películas que competirán en el prestigioso festival.</p>
                                    <a href="#" class="news-card__link">Leer más →</a>
                                </div>
                            </article>
                        </div>

                        <div class="col-12 col-md-4">
                            <article class="news-card">
                                <img src="assets/images/noticias.jpeg" alt="Noticia 3" class="news-card__image">
                                <div class="news-card__content">
                                    <h3 class="news-card__title">Actor reconocido recibe premio especial</h3>
                                    <p class="news-card__excerpt">Homenaje a uno de los actores más influyentes.</p>
                                    <a href="#" class="news-card__link">Leer más →</a>
                                </div>
                            </article>
                        </div>

                    </div>
                </div>
            </section>

        </main>

        <footer class="footer">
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
