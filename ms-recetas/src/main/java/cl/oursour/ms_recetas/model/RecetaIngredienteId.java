package cl.oursour.ms_recetas.model;
import jakarta.persistence.*;
import java.io.Serializable;
import java.util.Objects;
@Embeddable
public class RecetaIngredienteId implements Serializable {
    @Column(name="id_receta") private Long idReceta;
    @Column(name="id_ingrediente") private Long idIngrediente;
    public RecetaIngredienteId() {}
    public RecetaIngredienteId(Long idReceta, Long idIngrediente) {this.idReceta=idReceta;this.idIngrediente=idIngrediente;}
    public Long getIdReceta(){return idReceta;}
    public void setIdReceta(Long v){idReceta=v;}
    public Long getIdIngrediente(){return idIngrediente;}
    public void setIdIngrediente(Long v){idIngrediente=v;}
    @Override public boolean equals(Object o){ if(this==o)return true; if(!(o instanceof RecetaIngredienteId x))return false;return Objects.equals(idReceta,x.idReceta)&&Objects.equals(idIngrediente,x.idIngrediente);}
    @Override public int hashCode(){return Objects.hash(idReceta,idIngrediente);}
}
