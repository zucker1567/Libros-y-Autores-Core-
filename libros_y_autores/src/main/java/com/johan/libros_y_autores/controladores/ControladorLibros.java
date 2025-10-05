package com.johan.libros_y_autores.controladores;

import java.util.HashMap;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;





@Controller
public class ControladorLibros {
    private static HashMap<String, String> listaLibros = new HashMap<String, String>();

        public ControladorLibros() {
        listaLibros.put("Odisea", "Homero");	
        listaLibros.put("Don Quijote de la Mancha", "Miguel de Cervantes");
        listaLibros.put("El Código Da Vinci", "Dan Brown");		
        listaLibros.put("Alicia en el país de las maravillas", "Lewis Carroll");
        listaLibros.put("El Hobbit", "J.R.R. Tolkien");	
        listaLibros.put("El alquimista", "Paulo Coelho");	
    }

    @GetMapping("/libros")
	public String obtenerTodosLosLibros(Model modelo) {	 
		modelo.addAttribute("listaLibros", listaLibros);
		
		return "libros";
	}


    @GetMapping("/libros/{nombre}")
    public String obtenerInformacionLibro(@PathVariable String nombre,
                                        Model modelo) {
        String nombreNormalizado = nombre.trim().toLowerCase();                                
        
        for(String clave: listaLibros.keySet())
        if (clave.toLowerCase().equals(nombreNormalizado)) {
            modelo.addAttribute("nombreLibro", clave);
            modelo.addAttribute("nombreAutor", listaLibros.get(clave));
        }else{
            modelo.addAttribute("mensajeError", "el libro no se encuentra en nuestra lista");
        }
        return "detalleLibro";
    }
    
    @GetMapping("/formulario/libro")
    public String fomrularioLibro() {
        return "formularioLibro";
    }
    
    @PostMapping("/procesa/libro")
    public String agregarLibro(@RequestParam String nombre,
                                @RequestParam String autor,
                                Model modelo) {
        listaLibros.put(nombre, autor);
        modelo.addAttribute("nombreLibro", nombre);
        modelo.addAttribute("nombreAutor", autor);
        return "redirect:/libros";
    }
    
}
