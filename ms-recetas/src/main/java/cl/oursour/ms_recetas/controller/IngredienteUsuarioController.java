package cl.oursour.ms_recetas.controller;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import cl.oursour.ms_recetas.dto.RecomendacionDTO;
import cl.oursour.ms_recetas.model.IngredienteUsuario;
import cl.oursour.ms_recetas.service.IngredienteUsuarioService;
import cl.oursour.ms_recetas.service.RecetaService;

@RestController
@RequestMapping("/ingredientes-usuario")
public class IngredienteUsuarioController {

    private final IngredienteUsuarioService service;
    private final RecetaService recetaService;

    public IngredienteUsuarioController(
            IngredienteUsuarioService service,
            RecetaService recetaService) {
        this.service = service;
        this.recetaService = recetaService;
    }

    @GetMapping("/{usuario}")
    public List<IngredienteUsuario> listar(
            @PathVariable Long usuario) {
        return service.listar(usuario);
    }

    @PostMapping("/{usuario}/{ingrediente}")
    @ResponseStatus(HttpStatus.CREATED)
    public IngredienteUsuario guardar(
            @PathVariable Long usuario,
            @PathVariable Long ingrediente) {
        return service.guardar(usuario, ingrediente);
    }

    @DeleteMapping("/{usuario}/{ingrediente}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void eliminar(
            @PathVariable Long usuario,
            @PathVariable Long ingrediente) {
        service.eliminar(usuario, ingrediente);
    }

    @GetMapping("/{usuario}/recomendaciones")
    public List<RecomendacionDTO> recomendar(
            @PathVariable Long usuario) {

        List<Long> idsIngredientes = service.listar(usuario)
            .stream()
            .map(item -> item.getId().getIdIngrediente())
            .toList();

        return recetaService.recomendar(idsIngredientes);
    }
}
