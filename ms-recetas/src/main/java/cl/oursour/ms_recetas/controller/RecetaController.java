
package cl.oursour.ms_recetas.controller;

import cl.oursour.ms_recetas.model.Receta;
import cl.oursour.ms_recetas.dto.RecomendacionDTO;
import cl.oursour.ms_recetas.service.RecetaService;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/recetas")
public class RecetaController {

    private final RecetaService service;

    public RecetaController(RecetaService service) {
        this.service = service;
    }

    // Listar todas las recetas
    @GetMapping
    public List<Receta> listar() {
        return service.listar();
    }

    // Buscar receta por ID
    @GetMapping("/{id}")
    public Receta buscarPorId(@PathVariable Long id) {
        return service.buscarPorId(id);
    }

    // Buscar recetas por tipo de cóctel
    @GetMapping("/tipo/{tipo}")
    public List<Receta> buscarPorTipo(
            @PathVariable String tipo) {

        return service.buscarPorTipo(tipo);
    }

    // Buscar recetas por dificultad
    @GetMapping("/dificultad/{dificultad}")
    public List<Receta> buscarPorDificultad(
            @PathVariable String dificultad) {

        return service.buscarPorDificultad(dificultad);
    }

    // Buscar recetas por nombre
    @GetMapping("/buscar")
    public List<Receta> buscarPorNombre(
            @RequestParam String nombre) {

        return service.buscarPorNombre(nombre);
    }

    // Registrar nueva receta
    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public Receta guardar(@RequestBody Receta receta) {
        return service.guardar(receta);
    }

    // Actualizar receta existente
    @PutMapping("/{id}")
    public Receta actualizar(
            @PathVariable Long id,
            @RequestBody Receta receta) {

        return service.actualizar(id, receta);
    }

    // Eliminar receta
    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void eliminar(@PathVariable Long id) {
        service.eliminar(id);
    }

    // Recomendar recetas por ingredientes disponibles
    @PostMapping("/recomendar")
    public List<RecomendacionDTO> recomendar(
            @RequestBody List<Long> idsIngredientes) {

        return service.recomendar(idsIngredientes);
    }
}
