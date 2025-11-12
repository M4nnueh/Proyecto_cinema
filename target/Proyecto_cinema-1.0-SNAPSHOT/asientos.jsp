<%@page import="com.mycompany.proyecto_cinema.DAO.*"%>
<%@page import="com.mycompany.proyecto_cinema.model.*"%>
<%@page import="java.util.*"%>

<%
    int funcionId = Integer.parseInt(request.getParameter("funcionId"));
    AsientoDAO dao = new AsientoDAO();
    List<Asiento> lista = dao.listar(funcionId);
%>

<h2>Selecciona tus asientos</h2>

<form action="ComprarServlet" method="POST">
    <input type="hidden" name="funcionId" value="<%=funcionId%>">

    <% for(Asiento a : lista){ %>
        <label>
            <input type="checkbox" <% if(a.isOcupado()){ %> disabled <% } %> 
                   name="asientoId" value="<%=a.getId()%>">
            <%=a.getCodigo()%> <% if(a.isOcupado()){ out.print("(Ocupado)"); } %>
        </label><br>
    <% } %>

    <button>Comprar</button>
</form>
