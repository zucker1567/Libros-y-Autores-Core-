<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Detalles de libros</title>
</head>
<body>
    <div >
		<div >
			<div >
				<h1 >${nombreLibro}</h1>
				<c:if test="${not empty nombreLibro}">
					<h3>Titulo: ${nombreLibro}</h3>
					<h4>Autor: ${nombreAutor}</h4>
					<a href="/libros">Volver</a>
				</c:if>
				<c:if test="${empty nombreLibro}">
					<h3>${mensajeError}</h3>
					<a href="/libros">Volver</a>
				</c:if>
			</div>
		</div>
	</div>
</body>
</html>