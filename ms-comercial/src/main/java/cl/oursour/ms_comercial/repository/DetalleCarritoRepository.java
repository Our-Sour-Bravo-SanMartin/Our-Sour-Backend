package cl.oursour.ms_comercial.repository;

import cl.oursour.ms_comercial.model.DetalleCarrito;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface DetalleCarritoRepository
        extends JpaRepository<DetalleCarrito, Long> {

    List<DetalleCarrito> findByCarrito_IdCarrito(Long idCarrito);

    List<DetalleCarrito> findByCarrito_IdCarritoAndProducto_IdProducto(
        Long idCarrito,
        Long idProducto
    );

    void deleteByCarrito_IdCarrito(Long idCarrito);
}