package cl.oursour.ms_usuarios.controller;

import org.springframework.http.HttpStatus;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import cl.oursour.ms_usuarios.dto.ActualizarPerfilDTO;
import cl.oursour.ms_usuarios.dto.CambiarPasswordDTO;
import cl.oursour.ms_usuarios.dto.LoginDTO;
import cl.oursour.ms_usuarios.dto.LoginRespuestaDTO;
import cl.oursour.ms_usuarios.dto.RegistroDTO;
import cl.oursour.ms_usuarios.dto.UsuarioRespuestaDTO;
import cl.oursour.ms_usuarios.model.Usuario;
import cl.oursour.ms_usuarios.service.LoginService;
import cl.oursour.ms_usuarios.service.UsuarioService;
import jakarta.validation.Valid;

@RestController
@RequestMapping("/usuarios")
public class UsuarioController {

    private final UsuarioService service;
    private final LoginService loginService;

    public UsuarioController(
            UsuarioService service,
            LoginService loginService) {

        this.service = service;
        this.loginService = loginService;
    }

    // Registrar un nuevo cliente
    @PostMapping("/registro")
    @ResponseStatus(HttpStatus.CREATED)
    public UsuarioRespuestaDTO registrar(
            @RequestBody RegistroDTO datos) {

        Usuario nuevo = new Usuario();

        nuevo.setNombre(datos.nombre());
        nuevo.setApellido(datos.apellido());
        nuevo.setCorreo(datos.correo());
        nuevo.setPassword(datos.password());

        Usuario guardado = service.registrar(nuevo);

        return UsuarioRespuestaDTO.desdeUsuario(guardado);
    }

    // Validar credenciales y generar un JWT
    @PostMapping("/login")
    public LoginRespuestaDTO login(
            @Valid @RequestBody LoginDTO datos) {

        return loginService.login(datos);
    }

    // Consultar el perfil del usuario autenticado
    @GetMapping("/perfil")
    public UsuarioRespuestaDTO perfil(
            Authentication authentication) {

        Usuario usuario = service.buscarPorCorreo(
            authentication.getName()
        );

        return UsuarioRespuestaDTO.desdeUsuario(usuario);
    }

    // Actualizar el perfil del usuario autenticado
    @PutMapping("/perfil")
    public UsuarioRespuestaDTO actualizarPerfil(
            Authentication authentication,
            @RequestBody ActualizarPerfilDTO datos) {

        Usuario actualizado = service.actualizarPerfil(
            authentication.getName(),
            datos.nombre(),
            datos.apellido()
        );

        return UsuarioRespuestaDTO.desdeUsuario(actualizado);
    }

    @PutMapping("/perfil/password")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void cambiarPassword(
            Authentication authentication,
            @Valid @RequestBody CambiarPasswordDTO datos) {

        service.cambiarPassword(
            authentication.getName(),
            datos.passwordActual(),
            datos.passwordNueva(),
            datos.confirmacionPassword()
        );
    }
}