package cl.oursour.ms_recetas.model;
import jakarta.persistence.*;
@Entity @Table(name="ingredientes_usuario")
public class IngredienteUsuario {
    @EmbeddedId private IngredienteUsuarioId id=new IngredienteUsuarioId();
    @MapsId("idIngrediente") @ManyToOne(fetch=FetchType.EAGER) @JoinColumn(name="id_ingrediente",nullable=false)
    private Ingrediente ingrediente;
    public IngredienteUsuario(){}
    public IngredienteUsuarioId getId(){return id;}
    public void setId(IngredienteUsuarioId id){this.id=id;}
    public Ingrediente getIngrediente(){return ingrediente;}
    public void setIngrediente(Ingrediente v){ingrediente=v; if(v!=null)id.setIdIngrediente(v.getIdIngrediente());}
}
