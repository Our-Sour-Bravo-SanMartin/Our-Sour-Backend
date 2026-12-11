
package cl.oursour.ms_recetas.controller;

import cl.oursour.ms_recetas.model.Ingrediente;
import cl.oursour.ms_recetas.service.IngredienteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.HttpStatus;

import java.util.List;

@RestController
@RequestMapping("/ingredientes")
public class IngredienteController {

    private final IngredienteService service;

    public IngredienteController(IngredienteService service) {
        this.service = service;
    }

    @GetMapping
    public List<Ingrediente> listar() {
        return service.listar();
    }

    @GetMapping("/{id}")
    public Ingrediente buscar(@PathVariable Long id) {
        return service.buscarPorId(id);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public Ingrediente guardar(@RequestBody Ingrediente ingrediente) {
        return service.guardar(ingrediente);
    }

    @PutMapping("/{id}")
    public Ingrediente actualizar(
            @PathVariable Long id,
            @RequestBody Ingrediente ingrediente) {
        return service.actualizar(id, ingrediente);
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void eliminar(@PathVariable Long id) {
        service.eliminar(id);
    }
}
