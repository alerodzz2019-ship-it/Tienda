<%-- 
    Document   : listar
    Created on : 14 jun 2026, 20:59:17
    Author     : alejandrorodriguez
--%>

<%@page import="java.util.*, modelo.Producto"%>

<h2>Lista de Productos</h2>

<%
    List<Producto> lista = (List<Producto>) request.getAttribute("lista");

    if (lista != null && !lista.isEmpty()) {
%>

<table border="1">
<tr>
    <th>ID</th>
    <th>Nombre</th>
    <th>Precio</th>
    <th>Stock</th>
</tr>

<%
    for (Producto p : lista) {
%>

<tr>
    <td><%= p.getId() %></td>
    <td><%= p.getNombre() %></td>
    <td><%= p.getPrecio() %></td>
    <td><%= p.getStock() %></td>
</tr>

<%
    }
%>

</table>

<%
} else {
%>

<p>No hay productos</p>

<%
}
%>

<br>
<a href="registrar.jsp">Registrar</a>