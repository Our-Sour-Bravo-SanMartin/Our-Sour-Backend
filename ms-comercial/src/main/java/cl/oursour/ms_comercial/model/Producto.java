package cl.oursour.ms_comercial.model;
import jakarta.persistence.*;
import java.math.BigDecimal;
@Entity @Table(name="productos_oursour")
public class Producto {
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) @Column(name="id_producto") private Long idProducto;
    @Column(name="nombre",length=150,nullable=false) private String nombre;
    @Column(name="descripcion",columnDefinition="TEXT") private String descripcion;
    @Column(name="precio",precision=10,scale=2,nullable=false) private BigDecimal precio;
    @Column(name="stock",nullable=false) private Integer stock;
    @Column(name="imagen_url",length=255) private String imagenUrl;
    public Producto(){}
    public Long getIdProducto(){return idProducto;}
    public void setIdProducto(Long v){idProducto=v;}
    public String getNombre(){return nombre;}
    public void setNombre(String v){nombre=v;}
    public String getDescripcion(){return descripcion;}
    public void setDescripcion(String v){descripcion=v;}
    public BigDecimal getPrecio(){return precio;}
    public void setPrecio(BigDecimal v){precio=v;}
    public Integer getStock(){return stock;}
    public void setStock(Integer v){stock=v;}
    public String getImagenUrl(){return imagenUrl;}
    public void setImagenUrl(String v){imagenUrl=v;}
}
