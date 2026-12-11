package cl.oursour.ms_recetas.service;
import cl.oursour.ms_recetas.model.*;
import cl.oursour.ms_recetas.repository.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import java.util.List;
@Service
public class RecetaIngredienteService {
    private final RecetaIngredienteRepository repository;
    private final RecetaRepository recetas;
    private final IngredienteRepository ingredientes;
    public RecetaIngredienteService(RecetaIngredienteRepository repository,RecetaRepository recetas,IngredienteRepository ingredientes){this.repository=repository;this.recetas=recetas;this.ingredientes=ingredientes;}
    @Transactional(readOnly=true) public List<RecetaIngrediente> listarPorReceta(Long id){
        if(!recetas.existsById(id))throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Receta no encontrada");
        return repository.findByReceta_IdReceta(id);
    }
    @Transactional(readOnly=true) public RecetaIngrediente buscarPorId(Long idReceta,Long idIngrediente){
        return repository.findById(new RecetaIngredienteId(idReceta,idIngrediente))
                .orElseThrow(()->new ResponseStatusException(HttpStatus.NOT_FOUND,"Relación no encontrada"));
    }
    @Transactional public RecetaIngrediente agregar(Long idReceta,Long idIngrediente,String cantidad,Boolean esOpcional){
        Receta receta=recetas.findById(idReceta).orElseThrow(()->new ResponseStatusException(HttpStatus.NOT_FOUND,"Receta no encontrada"));
        Ingrediente ingrediente=ingredientes.findById(idIngrediente).orElseThrow(()->new ResponseStatusException(HttpStatus.NOT_FOUND,"Ingrediente no encontrado"));
        if(repository.existsById(new RecetaIngredienteId(idReceta,idIngrediente)))throw new ResponseStatusException(HttpStatus.CONFLICT,"Ingrediente duplicado en receta");
        RecetaIngrediente detalle=new RecetaIngrediente();detalle.setReceta(receta);detalle.setIngrediente(ingrediente);
        detalle.setCantidad(cantidad);detalle.setEsOpcional(Boolean.TRUE.equals(esOpcional));return repository.save(detalle);
    }
    @Transactional public RecetaIngrediente actualizar(Long idReceta,Long idIngrediente,String cantidad,Boolean esOpcional){
        RecetaIngrediente detalle=buscarPorId(idReceta,idIngrediente);detalle.setCantidad(cantidad);
        if(esOpcional!=null)detalle.setEsOpcional(esOpcional);return repository.save(detalle);
    }
    @Transactional public void eliminar(Long idReceta,Long idIngrediente){
        RecetaIngrediente detalle=buscarPorId(idReceta,idIngrediente);
        detalle.getReceta().getIngredientes().remove(detalle); // orphanRemoval elimina la fila
    }
}
