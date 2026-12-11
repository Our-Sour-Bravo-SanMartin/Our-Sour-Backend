package cl.oursour.ms_comercial.model;
import jakarta.persistence.*;
import java.math.BigDecimal;
@Entity @Table(name="detalle_pedido")
public class DetallePedido {
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) @Column(name="id_detalle_pedido") private Long idDetallePedido;
    @ManyToOne(fetch=FetchType.EAGER) @JoinColumn(name="id_pedido",nullable=false) private Pedido pedido;
    @ManyToOne(fetch=FetchType.EAGER) @JoinColumn(name="id_producto",nullable=false) private Producto producto;
    @Column(name="cantidad",nullable=false) private Integer cantidad;
    @Column(name="precio_unitario",precision=10,scale=2,nullable=false) private BigDecimal precioUnitario;
    public DetallePedido(){}
    public Long getIdDetallePedido(){return idDetallePedido;}
    public Pedido getPedido(){return pedido;}
    public void setPedido(Pedido v){pedido=v;}
    public Producto getProducto(){return producto;}
    public void setProducto(Producto v){producto=v;}
    public Integer getCantidad(){return cantidad;}
    public void setCantidad(Integer v){cantidad=v;}
    public BigDecimal getPrecioUnitario(){return precioUnitario;}
    public void setPrecioUnitario(BigDecimal v){precioUnitario=v;}
}
