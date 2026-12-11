
package cl.oursour.ms_recetas.model;

import jakarta.persistence.*;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "recetas")
public class Receta {

    // Identificador de la receta
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_receta")
    private Long idReceta;

    // Nombre de la receta
    @Column(name = "nombre", nullable = false, length = 150)
    private String nombre;

    // Descripción del cóctel
    @Column(name = "descripcion", length = 150)
    private String descripcion;

    // Tipo de cóctel
    @Column(name = "tipo", nullable = false, length = 20)
    private String tipo;

    // Temperatura de preparación
    @Column(name = "temperatura_preparacion", length = 50)
    private String temperatura;

    // Nivel de dificultad
    @Column(name = "dificultad", nullable = false, length = 20)
    private String dificultad;

    // Imagen del cóctel
    @Column(name = "imagen_url", length = 255)
    private String imagenUrl;

    // Instrucciones de preparación
    @Column(
        name = "instrucciones_pasos",
        nullable = false,
        columnDefinition = "TEXT"
    )
    private String preparacion;

    // Cada receta pertenece a una categoría
    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "id_categoria", nullable = false)
    private CategoriaReceta categoria;

    // Una receta tiene varios ingredientes
    @OneToMany(
        mappedBy = "receta",
        cascade = CascadeType.ALL,
        orphanRemoval = true
    )
    private List<RecetaIngrediente> ingredientes =
            new ArrayList<>();

    // Constructor vacío requerido por JPA
    public Receta() {
    }

    // Getters y Setters

    public Long getIdReceta() {
        return idReceta;
    }

    public void setIdReceta(Long idReceta) {
        this.idReceta = idReceta;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public String getTemperatura() {
        return temperatura;
    }

    public void setTemperatura(String temperatura) {
        this.temperatura = temperatura;
    }

    public String getDificultad() {
        return dificultad;
    }

    public void setDificultad(String dificultad) {
        this.dificultad = dificultad;
    }

    public String getImagenUrl() {
        return imagenUrl;
    }

    public void setImagenUrl(String imagenUrl) {
        this.imagenUrl = imagenUrl;
    }

    public String getPreparacion() {
        return preparacion;
    }

    public void setPreparacion(String preparacion) {
        this.preparacion = preparacion;
    }

    public CategoriaReceta getCategoria() {
        return categoria;
    }

    public void setCategoria(CategoriaReceta categoria) {
        this.categoria = categoria;
    }

    public List<RecetaIngrediente> getIngredientes() {
        return ingredientes;
    }

    public void setIngredientes(
            List<RecetaIngrediente> ingredientes) {
        this.ingredientes = ingredientes;
    }
}
