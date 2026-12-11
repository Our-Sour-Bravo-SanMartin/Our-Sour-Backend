package cl.oursour.ms_recetas.model;
import jakarta.persistence.*;
import java.time.LocalDateTime;
@Entity @Table(name="metricas_receta_vistas")
public class MetricaRecetaVista {
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) @Column(name="id_vista") private Long idVista;
    @ManyToOne(fetch=FetchType.EAGER) @JoinColumn(name="id_receta",nullable=false) private Receta receta;
    @Column(name="id_usuario") private Long idUsuario; // ID externo de ms-usuarios, NO FK entre microservicios
    @Column(name="fecha_hora",nullable=false) private LocalDateTime fechaHora;
    public MetricaRecetaVista(){}
    @PrePersist public void prePersist(){if(fechaHora==null)fechaHora=LocalDateTime.now();}
    public Long getIdVista(){return idVista;}
    public Receta getReceta(){return receta;}
    public void setReceta(Receta v){receta=v;}
    public Long getIdUsuario(){return idUsuario;}
    public void setIdUsuario(Long v){idUsuario=v;}
    public LocalDateTime getFechaHora(){return fechaHora;}
}
