package cl.oursour.ms_recetas.service;
import cl.oursour.ms_recetas.model.*;
import cl.oursour.ms_recetas.repository.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
@Service
public class MetricaRecetaVistaService {
    private final MetricaRecetaVistaRepository repository;
    private final RecetaRepository recetas;
    public MetricaRecetaVistaService(MetricaRecetaVistaRepository r,RecetaRepository recetas){repository=r;this.recetas=recetas;}
    @Transactional public MetricaRecetaVista registrar(Long idReceta,Long idUsuario){
        Receta receta=recetas.findById(idReceta).orElseThrow(()->new ResponseStatusException(HttpStatus.NOT_FOUND,"Receta no encontrada"));
        MetricaRecetaVista vista=new MetricaRecetaVista();vista.setReceta(receta);vista.setIdUsuario(idUsuario);return repository.save(vista);
    }
    @Transactional(readOnly=true) public long contar(Long idReceta){return repository.countByReceta_IdReceta(idReceta);}
}
