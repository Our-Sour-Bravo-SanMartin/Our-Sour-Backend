
package cl.oursour.ms_recetas.controller;

import cl.oursour.ms_recetas.model.CategoriaReceta;
import cl.oursour.ms_recetas.service.CategoriaRecetaService;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/categorias")
public class CategoriaRecetaController {

    private final CategoriaRecetaService service;

    // Constructor
    public CategoriaRecetaController(
            CategoriaRecetaService service) {
        this.service = service;
    }

    // Listar todas las categorías
    @GetMapping
    public List<CategoriaReceta> listar() {
        return service.listar();
    }

    // Buscar categoría por ID
    @GetMapping("/{id}")
    public CategoriaReceta buscarPorId(
            @PathVariable Long id) {

        return service.buscarPorId(id);
    }

    // Registrar una categoría nueva
    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public CategoriaReceta guardar(
            @RequestBody CategoriaReceta categoria) {

        return service.guardar(categoria);
    }

    // Actualizar una categoría existente
    @PutMapping("/{id}")
    public CategoriaReceta actualizar(
            @PathVariable Long id,
            @RequestBody CategoriaReceta categoria) {

        return service.actualizar(id, categoria);
    }

    // Eliminar una categoría
    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void eliminar(@PathVariable Long id) {

        service.eliminar(id);
    }
}
