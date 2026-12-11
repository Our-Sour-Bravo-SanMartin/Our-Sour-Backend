package cl.oursour.ms_comercial.service;

import org.springframework.http.HttpStatus;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

@Service
public class UsuarioAutenticado {

    public Long obtenerId() {

        Authentication authentication =
            SecurityContextHolder.getContext().getAuthentication();

        if (authentication == null ||
                !authentication.isAuthenticated() ||
                !(authentication.getPrincipal() instanceof Jwt jwt)) {

            throw accesoNoValido();
        }

        Object valor = jwt.getClaims().get("idUsuario");

        if (!(valor instanceof Number numero)) {
            throw accesoNoValido();
        }

        long idUsuario = numero.longValue();

        if (idUsuario <= 0) {
            throw accesoNoValido();
        }

        return idUsuario;
    }

    private ResponseStatusException accesoNoValido() {
        return new ResponseStatusException(
            HttpStatus.UNAUTHORIZED,
            "Se requiere un token válido con el ID del usuario"
        );
    }
}