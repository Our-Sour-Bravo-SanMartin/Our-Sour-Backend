package cl.oursour.ms_recetas.model;
import jakarta.persistence.*;
import java.io.Serializable;
import java.util.Objects;
@Embeddable
public class IngredienteUsuarioId implements Serializable {
    @Column(name="id_usuario",nullable=false) private Long idUsuario;
    @Column(name="id_ingrediente",nullable=false) private Long idIngrediente;
    public IngredienteUsuarioId(){}
    public IngredienteUsuarioId(Long u,Long i){idUsuario=u;idIngrediente=i;}
    public Long getIdUsuario(){return idUsuario;}
    public void setIdUsuario(Long v){idUsuario=v;}
    public Long getIdIngrediente(){return idIngrediente;}
    public void setIdIngrediente(Long v){idIngrediente=v;}
    @Override public boolean equals(Object o){return this==o||(o instanceof IngredienteUsuarioId x&&Objects.equals(idUsuario,x.idUsuario)&&Objects.equals(idIngrediente,x.idIngrediente));}
    @Override public int hashCode(){return Objects.hash(idUsuario,idIngrediente);}
}
