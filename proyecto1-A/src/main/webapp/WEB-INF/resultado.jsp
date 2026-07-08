<%@ page import="mx.edu.utez.proyecto1a.Producto" %>

<%
    Producto producto = (Producto) request.getAttribute("producto");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Producto Registrado</title>

    <style>
        body{
            font-family: Arial;
            background:#f2f2f2;
        }

        .contenedor{
            width:450px;
            margin:50px auto;
            background:white;
            padding:20px;
            border-radius:10px;
            box-shadow:0 0 10px gray;
        }

        h2{
            color:#3498db;
        }
    </style>

</head>
<body>

<div class="contenedor">

    <h2>Producto Registrado</h2>

    <p><strong>Nombre:</strong> <%= producto.getNombre() %></p>

    <p><strong>Categoría:</strong> <%= producto.getCategoria() %></p>

    <p><strong>Precio:</strong> $<%= producto.getPrecio() %></p>

    <p><strong>Cantidad:</strong> <%= producto.getCantidad() %></p>

    <p><strong>Marca:</strong> <%= producto.getMarca() %></p>

    <p><strong>Total:</strong> $<%= producto.getTotal() %></p>

</div>

</body>
</html>