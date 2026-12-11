package cl.oursour.ms_comercial.model;
import java.io.Serializable;
import java.util.Objects;
import jakarta.persistence.*;
@Embeddable public class RecetaProductoId implements Serializable {
    @Column(name="id_receta") private Long idReceta;
    @Column(name="id_producto") private Long idProducto;
    public RecetaProductoId(){}
    public RecetaProductoId(Long r,Long p){idReceta=r;idProducto=p;}
    public Long getIdReceta(){return idReceta;}
    public void setIdReceta(Long v){idReceta=v;}
    public Long getIdProducto(){return idProducto;}
    public void setIdProducto(Long v){idProducto=v;}
    @Override public boolean equals(Object o){return this==o||(o instanceof RecetaProductoId x&&Objects.equals(idReceta,x.idReceta)&&Objects.equals(idProducto,x.idProducto));}
    @Override public int hashCode(){return Objects.hash(idReceta,idProducto);}
}
