package cl.oursour.ms_usuarios.dto;

public record LoginRespuestaDTO(
    String token,
    String tipo,
    long expiresIn,
    UsuarioRespuestaDTO usuario
) {}