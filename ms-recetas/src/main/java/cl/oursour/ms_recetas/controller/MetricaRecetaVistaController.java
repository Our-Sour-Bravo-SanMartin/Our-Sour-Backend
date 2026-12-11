package cl.oursour.ms_recetas.controller;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import cl.oursour.ms_recetas.model.MetricaRecetaVista;
import cl.oursour.ms_recetas.service.MetricaRecetaVistaService;
import cl.oursour.ms_recetas.service.UsuarioAutenticado;

@RestController
@RequestMapping("/metricas-recetas")
public class MetricaRecetaVistaController {

    private final MetricaRecetaVistaService service;
    private final UsuarioAutenticado usuarioAutenticado;

    public MetricaRecetaVistaController(
            MetricaRecetaVistaService service,
            UsuarioAutenticado usuarioAutenticado) {

        this.service = service;
        this.usuarioAutenticado = usuarioAutenticado;
    }

    @PostMapping("/{idReceta}/vistas")
    @ResponseStatus(HttpStatus.CREATED)
    public MetricaRecetaVista registrar(
            @PathVariable Long idReceta) {

        return service.registrar(
            idReceta,
            usuarioAutenticado.obtenerId()
        );
    }

    @GetMapping("/{idReceta}/vistas")
    public long contar(@PathVariable Long idReceta) {
        return service.contar(idReceta);
    }
}
