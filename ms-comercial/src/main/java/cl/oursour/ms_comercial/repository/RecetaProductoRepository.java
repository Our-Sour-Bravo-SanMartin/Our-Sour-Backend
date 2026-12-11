package cl.oursour.ms_comercial.repository;
import cl.oursour.ms_comercial.model.*;
import org.springframework.data.jpa.repository.JpaRepository;
public interface RecetaProductoRepository extends JpaRepository<RecetaProducto,RecetaProductoId> {
    java.util.List<RecetaProducto> findById_IdReceta(Long idReceta);
}
