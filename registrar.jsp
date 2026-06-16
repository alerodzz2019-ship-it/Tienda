<%-- 
    Document   : registrar
    Created on : 14 jun 2026, 20:58:59
    Author     : alejandrorodriguez
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registrar Producto</title>
</head>
<body>

<h2>Registrar Producto</h2>

<form action="ProductoServlet" method="post">

Nombre: <input type="text" name="nombre"><br><br>
Precio: <input type="number" step="0.01" name="precio"><br><br>
Stock: <input type="number" name="stock"><br><br>

<button type="submit">Guardar</button>

</form>

<br>
<a href="ProductoServlet">Ver productos</a>
