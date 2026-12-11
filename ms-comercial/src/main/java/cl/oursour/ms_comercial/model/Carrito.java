package cl.oursour.ms_comercial.model;
import jakarta.persistence.*;
@Entity @Table(name="carritos")
public class Carrito {
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) @Column(name="id_carrito") private Long idCarrito;
    @Column(name="id_usuario",nullable=false) private Long idUsuario; // ref externa, sin FK MySQL
    public Carrito(){}
    public Long getIdCarrito(){return idCarrito;}
    public void setIdCarrito(Long v){idCarrito=v;}
    public Long getIdUsuario(){return idUsuario;}
    public void setIdUsuario(Long v){idUsuario=v;}
}
