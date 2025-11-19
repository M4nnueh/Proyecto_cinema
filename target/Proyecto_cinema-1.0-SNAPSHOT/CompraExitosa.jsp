<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    int idTicket = 0;
    try {
        idTicket = Integer.parseInt(request.getParameter("id_ticket"));
    } catch(Exception e) {
        out.print("ID de ticket inválido");
        return;
    }

    // Variables para mostrar datos
    String pelicula = "";
    String sala = "";
    String asiento = "";
    String horario = "";
    String precio = "";

    try {
        Class.forName("org.postgresql.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/cinema_db", 
            "cinema_user", 
            "user" // <--- pon tu contraseña real
        );

        String sql = 
            "SELECT t.id, t.precio, " +
            "       p.titulo AS pelicula, " +
            "       s.nombre AS sala, " +
            "       a.codigo AS asiento, " +
            "       f.hora AS horario " +
            "FROM ticket t " +
            "JOIN funcion f ON t.id_funcion = f.id " +
            "JOIN pelicula p ON f.id_pelicula = p.id " +
            "JOIN sala s ON f.id_sala = s.id " +
            "JOIN asiento a ON t.id_asiento = a.id " +
            "WHERE t.id = ?";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, idTicket);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            pelicula = rs.getString("pelicula");
            sala = rs.getString("sala");
            asiento = rs.getString("asiento");
            horario = rs.getString("horario");
            precio = rs.getString("precio");
        } else {
            out.print("Ticket no encontrado");
            conn.close();
            return;
        }

        conn.close();

    } catch (Exception e) {
        out.print("Error al consultar ticket: " + e.getMessage());
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Compra Exitosa</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-lg p-4 text-center">

        <h2 class="text-success mb-3">¡Compra Exitosa! 🎉</h2>
        <p class="lead">Tu ticket fue generado correctamente.</p>

        <hr>

        <h4>Detalles del Ticket #<%= idTicket %></h4>

        <p><strong>Película:</strong> <%= pelicula %></p>
        <p><strong>Sala:</strong> <%= sala %></p>
        <p><strong>Asiento:</strong> <%= asiento %></p>
        <p><strong>Horario:</strong> <%= horario %></p>
        <p><strong>Precio:</strong> $<%= precio %></p>

        <a href="perfil.jsp" class="btn btn-primary mt-4">Ir a mi perfil</a>

    </div>
</div>

</body>
</html>
