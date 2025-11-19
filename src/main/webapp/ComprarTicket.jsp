<%@ page import="java.util.*" %>
<%@ page import="com.mycompany.proyecto_cinema.model.Asiento" %>
<%@ page import="com.mycompany.proyecto_cinema.model.Funcion" %>
<%@ page import="com.mycompany.proyecto_cinema.model.pelicula" %>
<%@ page import="com.mycompany.proyecto_cinema.DAO.AsientoDAO" %>
<%@ page import="com.mycompany.proyecto_cinema.DAO.FuncionDAO" %>
<%@ page import="com.mycompany.proyecto_cinema.DAO.PeliculaDAO" %>

<%
    // ============================ SESIÓN
    String usuario = (String) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("Login.jsp?error=login");
        return;
    }

    // ============================ ID FUNCIÓN
    String idFuncionParam = request.getParameter("id_funcion");
    if (idFuncionParam == null) {
        idFuncionParam = request.getParameter("id"); 
    }
    if (idFuncionParam == null) {
        out.println("<h2>Error: ID de función no recibido.</h2>");
        return;
    }

    int idFuncion = Integer.parseInt(idFuncionParam);

    FuncionDAO fdao = new FuncionDAO();
    Funcion f = fdao.getById(idFuncion);

    if (f == null) {
        out.println("<h2>Error: Función no encontrada.</h2>");
        return;
    }

    PeliculaDAO pdao = new PeliculaDAO();
    pelicula peli = pdao.getPelicula(f.getIdPelicula());

    AsientoDAO adao = new AsientoDAO();
    List<Asiento> asientos = adao.getAsientosDisponibles(idFuncion);
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Comprar Ticket - MovieSpot</title>
    <link rel="stylesheet" href="assets/css/stilitos-base.css">
    <link rel="stylesheet" href="assets/css/styles-comprarTicket.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>
<body>

<!-- HEADER -->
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
            <span style="color:white;">Hola, <%= usuario %>!</span>
            <a href="perfil.jsp" class="btn-login">Mi Perfil</a>
            <a href="Logout.jsp" class="btn-login">Cerrar Sesión</a>
        </div>
    </div>
</header>

<main class="container py-5">
    <div class="ticket-card shadow-sm p-4 rounded">

        <h2 class="mb-4">Comprar Ticket</h2>

        <div class="movie-info mb-4">
            <p><strong>Película:</strong> <%= (peli != null ? peli.getTitulo() : "Desconocida") %></p>
            <p><strong>Sala:</strong> <%= f.getIdSala() %></p>
            <p><strong>Fecha:</strong> <%= f.getFecha() %></p>
            <p><strong>Hora:</strong> <%= f.getHora() %></p>
        </div>

        <form action="ProcesarCompraServlet" method="POST" id="comp raForm">

            <input type="hidden" name="id_funcion" value="<%= f.getId() %>"/>
            <input type="hidden" name="id_asiento" id="selectedAsiento" requi  red/>

            <div class="asientos-container mb-4">
                <h4>Seleccione su asiento:</h4>
                <div class="asientos-grid">
                    <% for (Asiento a : asientos) { %>
                        <button type="button" class="asiento" data-id="<%= a.getId() %>">
                            <%= a.getCodigo() %>
                        </button>
                    <% } %>
                </div>
            </div>

            <div class="mb-4">
                <label for="id_metodo_pago">Método de pago:</label>
                <select name="id_metodo_pago" id="id_metodo_pago" required>
                    <option value="1">Tarjeta</option>
                    <option value="2">Nequi</option>
                    <option value="3">Efectivo</option>
                </select>
            </div>

            <button type="submit" class="btn btn-primary w-100">Comprar</button>
        </form>

    </div>
</main>

<script>
    // Selección de asiento
    const asientoBtns = document.querySelectorAll('.asiento');
    const inputSelected = document.getElementById('selectedAsiento');

    asientoBtns.forEach(btn => {
        btn.addEventListener('click', () => {
            asientoBtns.forEach(b => b.classList.remove('selected'));
            btn.classList.add('selected');
            inputSelected.value = btn.dataset.id;
        });
    });
</script>

</body>
</html>
