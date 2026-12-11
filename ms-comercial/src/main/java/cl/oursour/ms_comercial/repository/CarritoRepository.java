package cl.oursour.ms_comercial.repository;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import cl.oursour.ms_comercial.model.Carrito;

public interface CarritoRepository extends JpaRepository<Carrito,Long> {
    Optional<Carrito> findFirstByIdUsuarioOrderByIdCarritoDesc(
        Long idUsuario
    );
}
