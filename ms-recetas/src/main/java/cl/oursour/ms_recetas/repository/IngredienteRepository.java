package cl.oursour.ms_recetas.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import cl.oursour.ms_recetas.model.Ingrediente;

public interface IngredienteRepository
        extends JpaRepository<Ingrediente, Long> {

    boolean existsByNombreIgnoreCase(String nombre);

    boolean existsByNombreIgnoreCaseAndIdIngredienteNot(
        String nombre,
        Long idIngrediente
    );
}