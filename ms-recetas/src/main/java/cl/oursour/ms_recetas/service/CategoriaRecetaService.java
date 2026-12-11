
package cl.oursour.ms_recetas.service;

import cl.oursour.ms_recetas.model.CategoriaReceta;
import cl.oursour.ms_recetas.repository.CategoriaRecetaRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;

@Service
public class CategoriaRecetaService {

    private final CategoriaRecetaRepository repository;

    // Constructor
    public CategoriaRecetaService(
            CategoriaRecetaRepository repository) {
        this.repository = repository;
    }

    // Listar todas las categorías
    @Transactional(readOnly = true)
    public List<CategoriaReceta> listar() {
        return repository.findAll();
    }

    // Buscar categoría por ID
    @Transactional(readOnly = true)
    public CategoriaReceta buscarPorId(Long id) {

        return repository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND,
                "Categoría no encontrada"
            ));
    }

    // Registrar una categoría
    @Transactional
    public CategoriaReceta guardar(CategoriaReceta categoria) {

        if (categoria.getNombre() == null ||
            categoria.getNombre().isBlank()) {

            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "El nombre de la categoría es obligatorio"
            );
        }

        categoria.setIdCategoria(null);

        return repository.save(categoria);
    }

    // Actualizar una categoría
    @Transactional
    public CategoriaReceta actualizar(
            Long id,
            CategoriaReceta datos) {

        CategoriaReceta existente = buscarPorId(id);

        if (datos.getNombre() == null ||
            datos.getNombre().isBlank()) {

            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "El nombre de la categoría es obligatorio"
            );
        }

        existente.setNombre(datos.getNombre());
        existente.setDescripcion(datos.getDescripcion());

        return repository.save(existente);
    }

    // Eliminar una categoría
    @Transactional
    public void eliminar(Long id) {

        CategoriaReceta categoria = buscarPorId(id);

        repository.delete(categoria);
    }
}
