package cl.oursour.ms_recetas.repository;
import cl.oursour.ms_recetas.model.*;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
public interface RecetaIngredienteRepository extends JpaRepository<RecetaIngrediente, RecetaIngredienteId> {
    List<RecetaIngrediente> findByReceta_IdReceta(Long idReceta);
    List<RecetaIngrediente> findByIngrediente_IdIngrediente(Long idIngrediente);
}
