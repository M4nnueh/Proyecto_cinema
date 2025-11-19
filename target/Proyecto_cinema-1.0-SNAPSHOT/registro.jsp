<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="description" content="MovieSpot - Las mejores películas en cartelera y próximos estrenos">
    <meta name="robots" content="index, follow">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MovieSpot - Registro</title>

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="assets/css/stilitos-base.css">
    <link rel="stylesheet" href="assets/css/styles-register.css">
</head>

<body>

    <header class="header py-3">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center">
                <a href="index.jsp" class="header__logo"><span>Movie</span>Spot</a>

                <nav class="d-none d-md-block">
                    <ul class="nav__list d-flex list-unstyled m-0">
                        <li><a href="#cartelera" class="nav__link active">Cartelera</a></li>
                        <li><a href="catalogo.jsp" class="nav__link">Catálogo</a></li>
                        <li><a href="noticias.jsp" class="nav__link">Noticias</a></li>
                    </ul>
                </nav>

                <div class="user-actions">
                    <a href="#" class="d-none d-md-inline"> Cines</a>
                    <a href="login.jsp" class="btn-login">Mi Cuenta</a>
                </div>

                <div class="d-md-none">
                    <button class="btn text-white" type="button" aria-expanded="false"></button>
                </div>
            </div>
        </div>
    </header>

    <div class="register-box">
        <h2>Registra tu cuenta</h2>
        <p class="subtitulo">Disfruta estrenos, promociones y beneficios exclusivos</p>

        <!-- IMPORTANTE: action al servlet de registro -->
        <form action="Registro" method="POST">

            <label class="form-label">Nombre completo</label>
            <input type="text" class="form-control" name="nombre" placeholder="Ej: Juan Pérez" required>

            <label class="form-label">Correo electrónico</label>
            <input type="email" class="form-control" name="email" placeholder="test@test.com" required>

            <label class="form-label">Contraseña</label>
            <input type="password" class="form-control" name="password" placeholder="Mínimo 6 caracteres" required>

            <label class="form-label">Confirmar contraseña</label>
            <input type="password" class="form-control" name="confirmar" placeholder="Repite tu contraseña" required>

            

            <button type="submit" class="btn-register">Crear cuenta</button>
        </form>

        <p class="login-link">¿Ya tienes cuenta?
            <a href="login.jsp">Inicia sesión</a>
        </p>
    </div>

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
                        <a href="#">F</a>
                        <a href="#">T</a>
                        <a href="#">I</a>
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
