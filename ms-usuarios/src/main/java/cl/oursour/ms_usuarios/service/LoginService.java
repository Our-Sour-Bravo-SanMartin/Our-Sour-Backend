package cl.oursour.ms_usuarios.service;

import java.util.Locale;

import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import cl.oursour.ms_usuarios.dto.LoginDTO;
import cl.oursour.ms_usuarios.dto.LoginRespuestaDTO;
import cl.oursour.ms_usuarios.dto.UsuarioRespuestaDTO;
import cl.oursour.ms_usuarios.model.Usuario;
import cl.oursour.ms_usuarios.repository.UsuarioRepository;

@Service
public class LoginService {

    private final UsuarioRepository repository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;

    public LoginService(
            UsuarioRepository repository,
            PasswordEncoder passwordEncoder,
            JwtService jwtService) {

        this.repository = repository;
        this.passwordEncoder = passwordEncoder;
        this.jwtService = jwtService;
    }

    @Transactional(readOnly = true)
    public LoginRespuestaDTO login(LoginDTO datos) {

        String correo = datos.correo()
            .trim()
            .toLowerCase(Locale.ROOT);

        Usuario usuario = repository.findByCorreoIgnoreCase(correo)
            .orElseThrow(() -> credencialesIncorrectas());

        boolean passwordCorrecta = passwordEncoder.matches(
            datos.password(),
            usuario.getPassword()
        );

        if (!passwordCorrecta ||
                !Boolean.TRUE.equals(usuario.getActivo())) {

            throw credencialesIncorrectas();
        }

        String token = jwtService.generarToken(usuario);

        return new LoginRespuestaDTO(
            token,
            "Bearer",
            jwtService.getExpirationSeconds(),
            UsuarioRespuestaDTO.desdeUsuario(usuario)
        );
    }

    private ResponseStatusException credencialesIncorrectas() {
        return new ResponseStatusException(
            HttpStatus.UNAUTHORIZED,
            "Credenciales incorrectas"
        );
    }
}