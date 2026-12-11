package cl.oursour.ms_comercial.model;
import jakarta.persistence.*;
@Entity @Table(name="receta_producto_oursour")
public class RecetaProducto {
    @EmbeddedId private RecetaProductoId id=new RecetaProductoId();
    @MapsId("idProducto") @ManyToOne(fetch=FetchType.EAGER) @JoinColumn(name="id_producto",nullable=false) private Producto producto;
    public RecetaProducto(){}
    public RecetaProductoId getId(){return id;}
    public void setId(RecetaProductoId v){id=v;}
    public Producto getProducto(){return producto;}
    public void setProducto(Producto v){producto=v; if(v!=null)id.setIdProducto(v.getIdProducto());}
}
