package cl.oursour.ms_recetas.service;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import cl.oursour.ms_recetas.model.Ingrediente;
import cl.oursour.ms_recetas.repository.IngredienteRepository;

@Service
public class IngredienteService {

    private final IngredienteRepository repository;

    public IngredienteService(IngredienteRepository repository) {
        this.repository = repository;
    }

    @Transactional(readOnly = true)
    public List<Ingrediente> listar() {
        return repository.findAll();
    }

    @Transactional(readOnly = true)
    public Ingrediente buscarPorId(Long id) {
        return repository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND,
                "Ingrediente no encontrado"
            ));
    }

    @Transactional
    public Ingrediente guardar(Ingrediente ingrediente) {
        validarYLimpiar(ingrediente);

        if (repository.existsByNombreIgnoreCase(
                ingrediente.getNombre())) {
            throw new ResponseStatusException(
                HttpStatus.CONFLICT,
                "Ya existe un ingrediente con ese nombre"
            );
        }

        ingrediente.setIdIngrediente(null);
        return repository.save(ingrediente);
    }

    @Transactional
    public Ingrediente actualizar(Long id, Ingrediente datos) {
        Ingrediente existente = buscarPorId(id);
        validarYLimpiar(datos);

        if (repository.existsByNombreIgnoreCaseAndIdIngredienteNot(
                datos.getNombre(), id)) {
            throw new ResponseStatusException(
                HttpStatus.CONFLICT,
                "Ya existe un ingrediente con ese nombre"
            );
        }

        existente.setNombre(datos.getNombre());
        existente.setCategoria(datos.getCategoria());

        return repository.save(existente);
    }

    @Transactional
    public void eliminar(Long id) {
        Ingrediente ingrediente = buscarPorId(id);
        repository.delete(ingrediente);
    }

    private void validarYLimpiar(Ingrediente ingrediente) {
        if (ingrediente == null ||
                ingrediente.getNombre() == null ||
                ingrediente.getNombre().isBlank()) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "El nombre del ingrediente es obligatorio"
            );
        }

        String nombre = ingrediente.getNombre().trim();

        if (nombre.length() > 100) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "El nombre debe tener como máximo 100 caracteres"
            );
        }

        ingrediente.setNombre(nombre);

        if (ingrediente.getCategoria() != null) {
            String categoria = ingrediente.getCategoria().trim();

            if (categoria.length() > 50) {
                throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "La categoría debe tener como máximo 50 caracteres"
                );
            }

            ingrediente.setCategoria(categoria);
        }
    }
}
