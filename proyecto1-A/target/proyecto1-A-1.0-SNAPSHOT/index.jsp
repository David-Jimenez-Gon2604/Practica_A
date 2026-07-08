<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registro de Productos</title>

    <style>
        body{
            font-family: Arial;
            background:#f2f2f2;
        }

        .contenedor{
            width:400px;
            margin:50px auto;
            background:white;
            padding:20px;
            border-radius:10px;
            box-shadow:0 0 10px gray;
        }

        input{
            width:100%;
            padding:10px;
            margin-bottom:15px;
        }

        button{
            width:100%;
            padding:10px;
            background:#3498db;
            color:white;
            border:none;
            border-radius:5px;
        }
    </style>

    <script>
        function validarFormulario(){

            let nombre=document.getElementById("nombre").value;
            let categoria=document.getElementById("categoria").value;
            let precio=document.getElementById("precio").value;
            let cantidad=document.getElementById("cantidad").value;
            let marca=document.getElementById("marca").value;

            if(nombre=="" || categoria=="" || precio=="" || cantidad=="" || marca==""){
                alert("Todos los campos son obligatorios");
                return false;
            }

            if(precio<=0){
                alert("El precio debe ser mayor a 0");
                return false;
            }

            if(cantidad<=0){
                alert("La cantidad debe ser mayor a 0");
                return false;
            }

            return true;
        }
    </script>

</head>

<body>

<div class="contenedor">

    <h2>Registro de Producto</h2>

    <form action="producto" method="post" onsubmit="return validarFormulario()">

        Nombre:
        <input type="text" name="nombre" id="nombre">

        Categoría:
        <input type="text" name="categoria" id="categoria">

        Precio:
        <input type="number" name="precio" id="precio">

        Cantidad:
        <input type="number" name="cantidad" id="cantidad">

        Marca:
        <input type="text" name="marca" id="marca">

        <button type="submit">
            Registrar Producto
        </button>

    </form>

</div>

</body>
</html>