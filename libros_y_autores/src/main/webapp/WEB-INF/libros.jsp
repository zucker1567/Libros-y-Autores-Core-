<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Libros</title>
</head>
<body>
    <div>
		<div>
			<div>
				<h1 >Libros</h1>
				<c:forEach items = "${listaLibros}" var = "libro">
					<ul>
						<li>
							<a  href="/libros/${libro.key}">
								<h3>${libro.key}</h3>
							</a>
						</li>
					</ul>
					
				</c:forEach>
				<a  href="/formulario/libro">Agregar libro</a>
			</div>
		</div>
	</div>
</body>
</html>