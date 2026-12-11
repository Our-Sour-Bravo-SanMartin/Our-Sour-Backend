package cl.oursour.ms_comercial.model;
import jakarta.persistence.*;
@Entity @Table(name="detalle_carrito")
public class DetalleCarrito {
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) @Column(name="id_detalle_carrito") private Long idDetalleCarrito;
    @ManyToOne(fetch=FetchType.EAGER) @JoinColumn(name="id_carrito",nullable=false) private Carrito carrito;
    @ManyToOne(fetch=FetchType.EAGER) @JoinColumn(name="id_producto",nullable=false) private Producto producto;
    @Column(name="cantidad",nullable=false) private Integer cantidad;
    public DetalleCarrito(){}
    public Long getIdDetalleCarrito(){return idDetalleCarrito;}
    public Carrito getCarrito(){return carrito;}
    public void setCarrito(Carrito v){carrito=v;}
    public Producto getProducto(){return producto;}
    public void setProducto(Producto v){producto=v;}
    public Integer getCantidad(){return cantidad;}
    public void setCantidad(Integer v){cantidad=v;}
}
