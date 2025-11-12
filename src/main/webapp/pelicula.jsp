<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.mycompany.proyecto_cinema.model.pelicula"%>
<%@page import="com.mycompany.proyecto_cinema.DAO.PeliculaDAO"%>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    PeliculaDAO dao = new PeliculaDAO();
    pelicula p = dao.getPelicula(id); // Asegúrate que este método devuelva la película correctamente

    HttpSession ses = request.getSession(false);
    String nombreUsuario = null;

    if (ses != null && ses.getAttribute("usuario") != null) {
        nombreUsuario = (String) ses.getAttribute("usuario");
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>MovieSpot - <%= p.getTitulo() %></title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/stilitos-base.css">
</head>
<body>

<!-- HEADER -->
<header class="header py-3 bg-dark">
    <div class="container d-flex justify-content-between align-items-center flex-wrap">
        <a href="index.jsp" class="header__logo text-white text-decoration-none fs-4"><span>Movie</span>Spot</a>
        <nav class="d-none d-md-block">
            <ul class="nav__list d-flex list-unstyled m-0 gap-3">
                <li><a href="cartelera.jsp" class="nav__link text-white text-decoration-none">Cartelera</a></li>
                <li><a href="noticias.jsp" class="nav__link text-white text-decoration-none">Noticias</a></li>
                <li><a href="#" class="nav__link text-white text-decoration-none">Cines</a></li>
            </ul>
        </nav>
        <div class="user-actions d-flex align-items-center gap-2">
            <% if (nombreUsuario != null) { %>
                <span class="text-white">Hola, <%= nombreUsuario %>!</span>
                <a href="Logout.jsp" class="btn btn-outline-light btn-sm">Cerrar Sesión</a>
            <% } else { %>
                <a href="Login.jsp" class="btn btn-primary btn-sm">Iniciar Sesión <i class="bi bi-person"></i></a>
            <% } %>
        </div>
    </div>
</header>

<!-- MAIN -->
<main class="container py-5">
    <div class="row g-4">
        <!-- Imagen -->
        <div class="col-md-4">
            
            <img src="<%=p.getImagen()%>" alt="<%= p.getTitulo() %>" class="img-fluid rounded shadow">
        </div>

        <!-- Información película -->
        <div class="col-md-8">
            <h1><%= p.getTitulo() %></h1>
            <p><strong>Género:</strong> <%= p.getGenero() %></p>
            <p><strong>Duración:</strong> <%= p.getDuracion() %> Min</p>
            <p><strong>Clasificación:</strong> <%= p.getClasificacion() %></p>
            <p><strong>Descripción:</strong> <%= p.getSinopsis() %></p>

            <!-- Opciones -->
            <div class="mt-4 d-flex flex-wrap gap-3">
                <a href="comprarBoleta.jsp?id=<%= p.getId() %>" class="btn btn-success btn-lg">
                    <i class="bi bi-ticket-perforated"></i> Comprar Boleta
                </a>
                <a href="seleccionarHorario.jsp?id=<%= p.getId() %>" class="btn btn-info btn-lg text-white">
                    <i class="bi bi-calendar-event"></i> Seleccionar Horario
                </a>
            </div>
        </div>
    </div>

    <!-- Horarios disponibles -->
    <section class="mt-5">
        <h3>Horarios Disponibles</h3>
        <table class="table table-striped">
            <thead class="table-dark">
                <tr>
                    <th>Sala</th>
                    <th>Hora</th>
                    <th>Disponibilidad</th>
                    <th>Acción</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>Sala 1</td>
                    <td>15:00</td>
                    <td>50%</td>
                    <td><a href="comprarBoleta.jsp?id=<%= p.getId()%>&hora=15:00" class="btn btn-sm btn-success">Comprar</a></td>
                </tr>
                <tr>
                    <td>Sala 2</td>
                    <td>18:00</td>
                    <td>30%</td>
                    <td><a href="comprarBoleta.jsp?id=<%= p.getId()%>&hora=18:00" class="btn btn-sm btn-success">Comprar</a></td>
                </tr>
                <tr>
                    <td>Sala 3</td>
                    <td>21:00</td>
                    <td>75%</td>
                    <td><a href="comprarBoleta.jsp?id=<%= p.getId()%>&hora=21:00" class="btn btn-sm btn-success">Comprar</a></td>
                </tr>
            </tbody>
        </table>
    </section>
</main>

<!-- FOOTER -->
<footer class="footer bg-dark text-light pt-5">
    <div class="container">
        <div class="row gy-4">
            <div class="col-12 col-md-3">
                <h5>MovieSpot</h5>
                <p>La mejor experiencia de cine, ahora más cerca de ti.</p>
            </div>
            <div class="col-6 col-md-3">
                <h5>Enlaces Rápidos</h5>
                <ul class="list-unstyled">
                    <li><a href="cartelera.jsp" class="text-light text-decoration-none">Cartelera</a></li>
                    <li><a href="#estrenos" class="text-light text-decoration-none">Próximos Estrenos</a></li>
                    <li><a href="#combos" class="text-light text-decoration-none">Combos</a></li>
                    <li><a href="#news" class="text-light text-decoration-none">Noticias</a></li>
                </ul>
            </div>
            <div class="col-6 col-md-3">
                <h5>Soporte</h5>
                <ul class="list-unstyled">
                    <li><a href="#" class="text-light text-decoration-none">Contáctanos</a></li>
                    <li><a href="#" class="text-light text-decoration-none">Preguntas Frecuentes</a></li>
                    <li><a href="#" class="text-light text-decoration-none">Términos y Condiciones</a></li>
                    <li><a href="#" class="text-light text-decoration-none">Política de Privacidad</a></li>
                </ul>
            </div>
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
