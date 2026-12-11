package cl.oursour.ms_recetas.repository;
import cl.oursour.ms_recetas.model.MetricaRecetaVista;
import org.springframework.data.jpa.repository.JpaRepository;
public interface MetricaRecetaVistaRepository extends JpaRepository<MetricaRecetaVista,Long>{
    long countByReceta_IdReceta(Long idReceta);
}
