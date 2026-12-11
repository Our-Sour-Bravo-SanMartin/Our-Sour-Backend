package cl.oursour.ms_recetas.repository;
import cl.oursour.ms_recetas.model.*;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
public interface IngredienteUsuarioRepository extends JpaRepository<IngredienteUsuario,IngredienteUsuarioId>{
    List<IngredienteUsuario> findById_IdUsuario(Long idUsuario);
}
