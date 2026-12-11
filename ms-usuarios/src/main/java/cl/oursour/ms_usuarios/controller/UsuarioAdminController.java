
package cl.oursour.ms_usuarios.controller;

import cl.oursour.ms_usuarios.dto.UsuarioRespuestaDTO;
import cl.oursour.ms_usuarios.service.UsuarioService;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/usuarios/admin")
public class UsuarioAdminController {

    private final UsuarioService service;

    // Constructor
    public UsuarioAdminController(UsuarioService service) {
        this.service = service;
    }

    // 1. Listar todos los usuarios
    @GetMapping
    public List<UsuarioRespuestaDTO> listar() {

        return service.listar()
            .stream()
            .map(UsuarioRespuestaDTO::desdeUsuario)
            .toList();
    }

    // 2. Buscar usuario por ID
    @GetMapping("/{id}")
    public UsuarioRespuestaDTO buscarPorId(
            @PathVariable Long id) {

        return UsuarioRespuestaDTO.desdeUsuario(
            service.buscarPorId(id)
        );
    }

    // 3. Desactivar una cuenta
    @PatchMapping("/{id}/desactivar")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void desactivar(@PathVariable Long id) {

        service.desactivar(id);
    }
}
