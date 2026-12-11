
package cl.oursour.ms_recetas.repository;

import cl.oursour.ms_recetas.model.CategoriaReceta;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CategoriaRecetaRepository
        extends JpaRepository<CategoriaReceta, Long> {
}
