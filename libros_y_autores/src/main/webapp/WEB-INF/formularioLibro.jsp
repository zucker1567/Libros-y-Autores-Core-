<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulario Libro</title>
</head>
<body>
    <h2>Agregar un Nuevo Libro</h2>
    <form  method="post" action="/procesa/libro" >
        <div>
            <label for="nombre">
                nombre del libro:
            </label>
            <input type="text" id="nombre" name="nombre">
        </div>
        <div>
            <label for="autor">
                nombre del autor:
            </label>
            <input type="text" id="autor" name="autor">
        </div>
        <button>
            Agregar
        </button>
    </form>
    <a href="/libros">Volver</a>
</body>
</html>