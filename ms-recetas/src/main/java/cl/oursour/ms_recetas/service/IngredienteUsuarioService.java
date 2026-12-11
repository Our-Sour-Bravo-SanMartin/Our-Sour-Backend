package cl.oursour.ms_recetas.service;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import cl.oursour.ms_recetas.model.Ingrediente;
import cl.oursour.ms_recetas.model.IngredienteUsuario;
import cl.oursour.ms_recetas.model.IngredienteUsuarioId;
import cl.oursour.ms_recetas.repository.IngredienteRepository;
import cl.oursour.ms_recetas.repository.IngredienteUsuarioRepository;

@Service
public class IngredienteUsuarioService {

    private final IngredienteUsuarioRepository repository;
    private final IngredienteRepository ingredientes;
    private final UsuarioAutenticado usuarioAutenticado;

    public IngredienteUsuarioService(
        IngredienteUsuarioRepository repository,
        IngredienteRepository ingredientes,
        UsuarioAutenticado usuarioAutenticado) {

    this.repository = repository;
    this.ingredientes = ingredientes;
    this.usuarioAutenticado = usuarioAutenticado;
    }

    @Transactional(readOnly = true)
    public List<IngredienteUsuario> listar(Long idUsuario) {
        validarUsuarioPropio(idUsuario);

        return repository.findById_IdUsuario(idUsuario);
    }

    @Transactional
    public IngredienteUsuario guardar(
            Long idUsuario,
            Long idIngrediente) {

        validarUsuarioPropio(idUsuario);
        validarId(idIngrediente, "Ingrediente");

        Ingrediente ingrediente = ingredientes.findById(idIngrediente)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND,
                "Ingrediente no existe"
            ));

        IngredienteUsuarioId id =
            new IngredienteUsuarioId(idUsuario, idIngrediente);

        if (repository.existsById(id)) {
            throw new ResponseStatusException(
                HttpStatus.CONFLICT,
                "El usuario ya tiene registrado este ingrediente"
            );
        }

        IngredienteUsuario item = new IngredienteUsuario();
        item.setId(id);
        item.setIngrediente(ingrediente);

        return repository.save(item);
    }

    @Transactional
    public void eliminar(Long idUsuario, Long idIngrediente) {
        validarUsuarioPropio(idUsuario);
        validarId(idIngrediente, "Ingrediente");

        IngredienteUsuarioId id =
            new IngredienteUsuarioId(idUsuario, idIngrediente);

        if (!repository.existsById(id)) {
            throw new ResponseStatusException(
                HttpStatus.NOT_FOUND,
                "El usuario no tiene registrado este ingrediente"
            );
        }

        repository.deleteById(id);
    }

    private void validarId(Long id, String recurso) {
        if (id == null || id <= 0) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "El ID de " + recurso + " debe ser un número positivo"
            );
        }
    }

    private void validarUsuarioPropio(Long idUsuario) {

    Long idAutenticado = usuarioAutenticado.obtenerId();

    if (!idAutenticado.equals(idUsuario)) {
            throw new ResponseStatusException(
                HttpStatus.FORBIDDEN,
                "No tienes permiso para acceder a los ingredientes de otro usuario"
            );
        }
    }
}
