package cl.oursour.ms_recetas.model;
import jakarta.persistence.*;
import com.fasterxml.jackson.annotation.JsonIgnore;
@Entity @Table(name="detalle_receta_ingrediente")
public class RecetaIngrediente {
    @EmbeddedId private RecetaIngredienteId id = new RecetaIngredienteId();
    @JsonIgnore @MapsId("idReceta") @ManyToOne(fetch=FetchType.LAZY) @JoinColumn(name="id_receta",nullable=false)
    private Receta receta;
    @MapsId("idIngrediente") @ManyToOne(fetch=FetchType.EAGER) @JoinColumn(name="id_ingrediente",nullable=false)
    private Ingrediente ingrediente;
    @Column(name="cantidad",length=50) private String cantidad;
    @Column(name="es_opcional",nullable=false) private Boolean esOpcional=false;
    public RecetaIngrediente(){}
    public RecetaIngredienteId getId(){return id;}
    public void setId(RecetaIngredienteId id){this.id=id;}
    public Receta getReceta(){return receta;}
    public void setReceta(Receta v){receta=v; if(v!=null)id.setIdReceta(v.getIdReceta());}
    public Ingrediente getIngrediente(){return ingrediente;}
    public void setIngrediente(Ingrediente v){ingrediente=v;if(v!=null)id.setIdIngrediente(v.getIdIngrediente());}
    public String getCantidad(){return cantidad;}
    public void setCantidad(String v){cantidad=v;}
    public Boolean getEsOpcional(){return esOpcional;}
    public void setEsOpcional(Boolean v){esOpcional=v;}
}
