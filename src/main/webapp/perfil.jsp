<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Mi Perfil | MovieSpot</title>
  <link rel="stylesheet" href="styles/styles-profile.css">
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

  <div class="container">
    <div class="profile-card">

      <h2 class="title">Mi Perfil</h2>

      <form class="form">
        <label>Nombre Completo</label>
        <input type="text" value="Juan PÃ©rez">

        <label>Correo ElectrÃ³nico</label>
        <input type="email" value="juan@email.com">

        <label>Cambiar ContraseÃ±a</label>
        <input type="password" placeholder="Nueva contraseÃ±a">

        <button class="btn">Actualizar Perfil</button>
      </form>

      <div class="historial">
        <h3>Historial de Compras</h3>
        <ul>
          <li> Dunkerke  12/10/2025 â 2 Boletas</li>
          <li> Fight Club  20/09/2025 â 1 Boleta</li>
        </ul>
      </div>

      <a href="index.html" class="logout">Cerrar SesiÃ³n</a>

    </div>
  </div>

</body>
</html>
