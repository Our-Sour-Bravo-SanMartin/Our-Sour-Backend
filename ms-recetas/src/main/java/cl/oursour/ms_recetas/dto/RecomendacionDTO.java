
package cl.oursour.ms_recetas.dto;

import java.util.List;

public record RecomendacionDTO(
    Long idReceta,
    String nombre,
    String dificultad,
    String temperatura,
    String imagenUrl,
    int totalIngredientes,
    int ingredientesDisponibles,
    int ingredientesFaltantes,
    double porcentajeCoincidencia,
    boolean puedePreparar,
    List<String> faltantes
) {}
