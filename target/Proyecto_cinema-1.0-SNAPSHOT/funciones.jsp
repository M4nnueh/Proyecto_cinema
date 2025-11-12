<%@page import="com.mycompany.proyecto_cinema.DAO.*"%>
<%@page import="com.mycompany.proyecto_cinema.model.*"%>
<%@page import="java.util.*"%>

<%
    int cineId = Integer.parseInt(request.getParameter("cineId"));
    int peliculaId = Integer.parseInt(request.getParameter("peliculaId"));

    FuncionDAO dao = new FuncionDAO();
    List<Funcion> funciones = dao.listarPorCineYPelicula(cineId, peliculaId);
%>

<h2>Funciones disponibles</h2>

<form action="asientos.jsp">
    <select name="funcionId">
        <% for(Funcion f : funciones){ %>
            <option value="<%=f.getId()%>"><%=f.getHorario()%> Sala:<%=f.getSala()%></option>
        <% } %>
    </select>
    <button>Ver asientos</button>
</form>
