
package cl.oursour.ms_usuarios.dto;

import cl.oursour.ms_usuarios.model.Usuario;
import java.time.LocalDateTime;

public record UsuarioRespuestaDTO(
    Long idUsuario,
    String nombre,
    String apellido,
    String correo,
    String rol,
    Boolean activo,
    LocalDateTime fechaRegistro
) {
    public static UsuarioRespuestaDTO desdeUsuario(
            Usuario usuario) {

        return new UsuarioRespuestaDTO(
            usuario.getIdUsuario(),
            usuario.getNombre(),
            usuario.getApellido(),
            usuario.getCorreo(),
            usuario.getRol(),
            usuario.getActivo(),
            usuario.getFechaRegistro()
        );
    }
}
