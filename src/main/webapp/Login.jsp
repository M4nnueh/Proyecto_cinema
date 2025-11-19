<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

    <head>
        <meta charset="UTF-8">
        <meta name="description" content="MovieSpot - Las mejores pelÃ­culas en cartelera y prÃ³ximos estrenos">
        <meta name="robots" content="index, follow">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>MovieSpot - PelÃ­culas en cartelera</title>

        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="assets/css/stilitos-base.css">
        <link rel="stylesheet" href="assets/css/styles-login.css">

    </head>


    <body>

        <header class="header py-3">
            <div class="container">
                <div class="d-flex justify-content-between align-items-center">
                    <a href="index.jsp" class="header__logo"><span>Movie</span>Spot</a>

                    <nav class="d-none d-md-block">
                        <ul class="nav__list d-flex list-unstyled m-0">
                            <li><a href="cartelera.jsp" class="nav__link active">Cartelera</a></li>
                            <li><a href="catalogo.jsp" class="nav__link">Catalogo</a></li>
                            <li><a href="noticias.jsp" class="nav__link">Noticias</a></li>
                        </ul>
                    </nav>


                    <div class="user-actions">
                        <a href="#" class="d-none d-md-inline"> Cines</a>
                        <a href="Login" class="btn-login"> Mi Cuenta</a>    
                    </div>

                    <div class="d-md-none">
                        <button class="btn text-white" type="button" aria-expanded="false">

                        </button>
                    </div>
                </div>
            </div>
        </header>

        <main>
            <div class="login-box">
                <h2 class="section__title">Iniciar sesion</h2>

                <form action="Login" method="POST">
                    <label class="form-label">Correo electronico</label>
                    <div class="input-box">
                        <input type="email" name="email" placeholder="Tu correo" required>
                    </div>

                    <label class="form-label">Contraseña</label>
                    <div class="input-box">
                        <input type="password" name="password" placeholder="Tu contraseña" required>
                    </div>

                    <button type="submit" class="btn-login">Ingresar</button>
                </form>

                <div class="extra-links">
                    <p>¿No tienes cuenta?<a href="${pageContext.request.contextPath}/registro.jsp">Regístrate aquí</a>

                </div>
            </div>
        </main>

    </body>

</html>