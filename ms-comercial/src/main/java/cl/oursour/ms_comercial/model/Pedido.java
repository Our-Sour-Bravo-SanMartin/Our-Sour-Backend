package cl.oursour.ms_comercial.model;
import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;
@Entity @Table(name="pedidos")
public class Pedido {
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) @Column(name="id_pedido") private Long idPedido;
    @Column(name="id_usuario",nullable=false) private Long idUsuario;
    @Column(name="monto_total",nullable=false,precision=10,scale=2) private BigDecimal montoTotal;
    @Column(name="estado",nullable=false,length=20) private String estado;
    @Column(name="fecha_pedido",nullable=false) private LocalDateTime fechaPedido;
    public Pedido(){}
    @PrePersist public void prePersist(){if(fechaPedido==null)fechaPedido=LocalDateTime.now();}
    public Long getIdPedido(){return idPedido;}
    public Long getIdUsuario(){return idUsuario;}
    public void setIdUsuario(Long v){idUsuario=v;}
    public BigDecimal getMontoTotal(){return montoTotal;}
    public void setMontoTotal(BigDecimal v){montoTotal=v;}
    public String getEstado(){return estado;}
    public void setEstado(String v){estado=v;}
    public LocalDateTime getFechaPedido(){return fechaPedido;}
}
