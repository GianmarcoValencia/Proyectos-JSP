<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registro de Visitas</title>
</head>
<body style="font-family: Arial; background-color: #f5f5f5; padding: 20px;">

<%
    // Obtener la fecha y hora actual
    java.util.Date fecha = new java.util.Date();
    java.text.SimpleDateFormat formato = new java.text.SimpleDateFormat("HH:mm:ss");
    String horaActual = formato.format(fecha);

    // Determinar el saludo según la hora
    String saludo;
    int hora = Integer.parseInt(horaActual.substring(0, 2));

    if (hora < 12) {
        saludo = "¡Buenos días!";
    } else if (hora < 18) {
        saludo = "¡Buenas tardes!";
    } else {
        saludo = "¡Buenas noches!";
    }

    // Contador de visitas usando sesión
    Integer contador = (Integer) session.getAttribute("contadorVisitas");
    if (contador == null) {
        contador = 1;
    } else {
        contador++;
    }
    session.setAttribute("contadorVisitas", contador);
%>

    <h1 style="color:#2c3e50;">Sistema de Registro de Visitas</h1>
    <h2><%= saludo %></h2>
    <p>Hora actual: <strong><%= horaActual %></strong></p>
    <p>Has visitado esta página <strong><%= contador %></strong> veces durante esta sesión.</p>

    <hr>
    <p style="font-size: small; color: gray;">
        Desarrollado en JSP - Apache Tomcat<br>
        &copy; 2025
    </p>

</body>
</html>
