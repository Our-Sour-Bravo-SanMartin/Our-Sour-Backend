package cl.oursour.ms_recetas.controller;
import cl.oursour.ms_recetas.model.RecetaIngrediente;
import cl.oursour.ms_recetas.service.RecetaIngredienteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.HttpStatus;
import java.util.List;
@RestController @RequestMapping("/receta-ingredientes")
public class RecetaIngredienteController {
    private final RecetaIngredienteService service;
    public RecetaIngredienteController(RecetaIngredienteService service){this.service=service;}
    @GetMapping("/receta/{idReceta}") public List<RecetaIngrediente> listar(@PathVariable Long idReceta){return service.listarPorReceta(idReceta);}
    @GetMapping("/{idReceta}/{idIngrediente}") public RecetaIngrediente buscar(@PathVariable Long idReceta,@PathVariable Long idIngrediente){return service.buscarPorId(idReceta,idIngrediente);}
    @PostMapping @ResponseStatus(HttpStatus.CREATED)
    public RecetaIngrediente agregar(@RequestParam Long idReceta,@RequestParam Long idIngrediente,
            @RequestParam(required=false) String cantidad,@RequestParam(defaultValue="false") Boolean esOpcional){
        return service.agregar(idReceta,idIngrediente,cantidad,esOpcional);
    }
    @PutMapping("/{idReceta}/{idIngrediente}")
    public RecetaIngrediente actualizar(@PathVariable Long idReceta,@PathVariable Long idIngrediente,
            @RequestParam(required=false) String cantidad,@RequestParam(required=false) Boolean esOpcional){
        return service.actualizar(idReceta,idIngrediente,cantidad,esOpcional);
    }
    @DeleteMapping("/{idReceta}/{idIngrediente}") @ResponseStatus(HttpStatus.NO_CONTENT)
    public void eliminar(@PathVariable Long idReceta,@PathVariable Long idIngrediente){service.eliminar(idReceta,idIngrediente);}
}
