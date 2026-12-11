
package cl.oursour.ms_usuarios.repository;

import cl.oursour.ms_usuarios.model.Usuario;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UsuarioRepository
        extends JpaRepository<Usuario, Long> {

    // Buscar un usuario por correo electrónico
    Optional<Usuario> findByCorreoIgnoreCase(String correo);

    // Comprobar si un correo ya está registrado
    boolean existsByCorreoIgnoreCase(String correo);
}
