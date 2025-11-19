<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0"> 
       <title>MovieSpot - Noticias</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
        <link rel="stylesheet" href="assets/css/stilitos-base.css">
        <link rel="stylesheet" href="assets/css/styles-news.css">
        <link rel="icon" type="image/x-icon" href="/images/favicon.ico">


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
                        <li><a href="noticias.jsp" class="nav__link active">Noticias</a></li>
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
            <h1 class="mb-4">🎬 Noticias del Cine</h1>
            <div class="row g-4">
                <!-- Noticia 1 -->
                <div class="col-md-4">
                    <article class="card h-100">
                        <img src="images/img10.jpg" class="card-img-top" alt="Noticia 1">
                        <div class="card-body">
                            <h5 class="card-title">Nuevo estreno rompe récords en taquilla</h5>
                            <p class="card-text">La última superproducción de Hollywood superó todas las expectativas.</p>
                            <a href="#" class="btn btn-primary btn-sm">Leer más &rarr;</a>
                        </div>
                    </article>
                </div>
                <!-- Noticia 2 -->
                <div class="col-md-4">
                    <article class="card h-100">
                        <img src="images/img11.jpg" class="card-img-top" alt="Noticia 2">
                        <div class="card-body">
                            <h5 class="card-title">Festival de Cine Internacional abre inscripciones</h5>
                            <p class="card-text">Directores de todo el mundo podrán participar con sus películas independientes.</p>
                            <a href="#" class="btn btn-primary btn-sm">Leer más &rarr;</a>
                        </div>
                    </article>
                </div>
                <!-- Noticia 3 -->
                <div class="col-md-4">
                    <article class="card h-100">
                        <img src="images/img12.jpg" class="card-img-top" alt="Noticia 3">
                        <div class="card-body">
                            <h5 class="card-title">Actriz famosa confirma nueva película</h5>
                            <p class="card-text">La estrella internacional se une a un proyecto de ciencia ficción.</p>
                            <a href="#" class="btn btn-primary btn-sm">Leer más &rarr;</a>
                        </div>
                    </article>
                </div>
                <!-- Puedes agregar más noticias con el mismo patrón -->
            </div>
        </main>

        <!-- FOOTER -->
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
