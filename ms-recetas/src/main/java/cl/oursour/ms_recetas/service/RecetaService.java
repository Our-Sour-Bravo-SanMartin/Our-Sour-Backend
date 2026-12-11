
package cl.oursour.ms_recetas.service;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import cl.oursour.ms_recetas.dto.RecomendacionDTO;
import cl.oursour.ms_recetas.model.CategoriaReceta;
import cl.oursour.ms_recetas.model.Ingrediente;
import cl.oursour.ms_recetas.model.Receta;
import cl.oursour.ms_recetas.model.RecetaIngrediente;
import cl.oursour.ms_recetas.repository.CategoriaRecetaRepository;
import cl.oursour.ms_recetas.repository.IngredienteRepository;
import cl.oursour.ms_recetas.repository.RecetaIngredienteRepository;
import cl.oursour.ms_recetas.repository.RecetaRepository;

@Service
public class RecetaService {

    private final RecetaRepository recetaRepository;
    private final IngredienteRepository ingredienteRepository;
    private final CategoriaRecetaRepository categoriaRepository;
    private final RecetaIngredienteRepository detalleRepository;

    public RecetaService(
            RecetaRepository recetaRepository,
            IngredienteRepository ingredienteRepository,
            CategoriaRecetaRepository categoriaRepository,
            RecetaIngredienteRepository detalleRepository) {

        this.recetaRepository = recetaRepository;
        this.ingredienteRepository = ingredienteRepository;
        this.categoriaRepository = categoriaRepository;
        this.detalleRepository = detalleRepository;
    }

    // Obtener todas las recetas
    @Transactional(readOnly = true)
    public List<Receta> listar() {
        return recetaRepository.findAll();
    }

    // Buscar receta por ID
    @Transactional(readOnly = true)
    public Receta buscarPorId(Long id) {

        return recetaRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND,
                "Receta no encontrada"
            ));
    }

    // Buscar recetas por tipo
    @Transactional(readOnly = true)
    public List<Receta> buscarPorTipo(String tipo) {
        return recetaRepository.findByTipoIgnoreCase(tipo);
    }

    // Buscar recetas por dificultad
    @Transactional(readOnly = true)
    public List<Receta> buscarPorDificultad(String dificultad) {
        return recetaRepository.findByDificultadIgnoreCase(dificultad);
    }

    // Buscar recetas por nombre
    @Transactional(readOnly = true)
    public List<Receta> buscarPorNombre(String nombre) {
        return recetaRepository.findByNombreContainingIgnoreCase(nombre);
    }

    // Registrar receta nueva
    @Transactional
    public Receta guardar(Receta receta) {

        validarDatos(receta);
        receta.setIdReceta(null);

        asociarCategoria(receta);
        asociarIngredientes(receta);

        return recetaRepository.save(receta);
    }

    // Actualizar receta existente
    @Transactional
    public Receta actualizar(Long id, Receta datos) {

        validarDatos(datos);
        Receta existente = buscarPorId(id);

        existente.setNombre(datos.getNombre());
        existente.setDescripcion(datos.getDescripcion());
        existente.setTipo(datos.getTipo());
        existente.setTemperatura(datos.getTemperatura());
        existente.setDificultad(datos.getDificultad());
        existente.setPreparacion(datos.getPreparacion());
        existente.setImagenUrl(datos.getImagenUrl());

        // Actualizar categoría
        existente.setCategoria(datos.getCategoria());
        asociarCategoria(existente);

        // Preparar los nuevos ingredientes antes de
        // reemplazar la colección administrada por JPA
        List<RecetaIngrediente> nuevos = new ArrayList<>();

        if (datos.getIngredientes() != null) {

            for (RecetaIngrediente detalle :
                    datos.getIngredientes()) {

                RecetaIngrediente nuevo =
                    new RecetaIngrediente();

                nuevo.setIngrediente(detalle.getIngrediente());
                nuevo.setCantidad(detalle.getCantidad());
                nuevo.setEsOpcional(
                    Boolean.TRUE.equals(detalle.getEsOpcional())
                );

                nuevos.add(nuevo);
            }
        }

        // No reemplazamos la lista completa:
        // conservamos la colección administrada por Hibernate
        existente.getIngredientes().clear();
        recetaRepository.flush(); // eliminar filas anteriores antes de insertar mismas claves compuestas
        existente.getIngredientes().addAll(nuevos);

        asociarIngredientes(existente);

        return recetaRepository.save(existente);
    }

    // Eliminar receta
    @Transactional
    public void eliminar(Long id) {

        Receta receta = buscarPorId(id);
        recetaRepository.delete(receta);
    }

    // Validar y asociar categoría existente
    private void asociarCategoria(Receta receta) {

        if (receta.getCategoria() == null ||
            receta.getCategoria().getIdCategoria() == null) {

            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Debes indicar el ID de la categoría"
            );
        }

        Long idCategoria =
            receta.getCategoria().getIdCategoria();

        CategoriaReceta categoria = categoriaRepository
            .findById(idCategoria)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Categoría no encontrada: " + idCategoria
            ));

        receta.setCategoria(categoria);
    }

    // Validar y asociar ingredientes existentes
    private void asociarIngredientes(Receta receta) {

        if (receta.getIngredientes() == null) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "La lista de ingredientes no puede ser nula"
            );
        }

        Set<Long> idsAgregados = new HashSet<>();

        for (RecetaIngrediente detalle :
                receta.getIngredientes()) {

            if (detalle.getIngrediente() == null ||
                detalle.getIngrediente()
                    .getIdIngrediente() == null) {

                throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Cada ingrediente debe tener un ID"
                );
            }

            Long idIngrediente =
                detalle.getIngrediente().getIdIngrediente();

            // Evitar duplicados dentro de la receta
            if (!idsAgregados.add(idIngrediente)) {
                throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "Ingrediente repetido: " + idIngrediente
                );
            }

            Ingrediente ingrediente = ingredienteRepository
                .findById(idIngrediente)
                .orElseThrow(() -> new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Ingrediente no encontrado: " + idIngrediente
                ));

            detalle.setIngrediente(ingrediente);
            detalle.setReceta(receta);

            if (detalle.getEsOpcional() == null) {
                detalle.setEsOpcional(false);
            }
        }
    }

    // Recomendar recetas según ingredientes disponibles
    @Transactional(readOnly = true)
    public List<RecomendacionDTO> recomendar(
            List<Long> idsIngredientes) {

        if (idsIngredientes == null ||
                idsIngredientes.contains(null)) {

            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Debes enviar identificadores válidos"
            );
        }

        Set<Long> disponibles =
            new HashSet<>(idsIngredientes);

        List<Receta> recetas = recetaRepository.findAll();

        List<RecomendacionDTO> resultados =
            new ArrayList<>();

        for (Receta receta : recetas) {

            List<RecetaIngrediente> detalles =
                receta.getIngredientes();

            if (detalles == null || detalles.isEmpty()) {
                continue;
            }

            int totalObligatorios = 0;
            int encontrados = 0;

            List<String> faltantes = new ArrayList<>();

            for (RecetaIngrediente detalle : detalles) {

                // Los ingredientes opcionales no impiden
                // que el usuario prepare la receta
                if (Boolean.TRUE.equals(
                        detalle.getEsOpcional())) {
                    continue;
                }

                totalObligatorios++;

                Ingrediente ingrediente =
                    detalle.getIngrediente();

                if (disponibles.contains(
                        ingrediente.getIdIngrediente())) {

                    encontrados++;

                } else {

                    faltantes.add(ingrediente.getNombre());
                }
            }

            int cantidadFaltantes =
                totalObligatorios - encontrados;

            // Si todos los ingredientes son opcionales,
            // la receta se considera preparable
            double porcentaje =
                totalObligatorios == 0
                    ? 100.0
                    : (encontrados * 100.0)
                        / totalObligatorios;

            RecomendacionDTO resultado =
                new RecomendacionDTO(
                    receta.getIdReceta(),
                    receta.getNombre(),
                    receta.getDificultad(),
                    receta.getTemperatura(),
                    receta.getImagenUrl(),
                    totalObligatorios,
                    encontrados,
                    cantidadFaltantes,
                    porcentaje,
                    cantidadFaltantes == 0,
                    faltantes
                );

            resultados.add(resultado);
        }

        // Priorizar mayor coincidencia
        resultados.sort(
            (a, b) -> Double.compare(
                b.porcentajeCoincidencia(),
                a.porcentajeCoincidencia()
            )
        );

        return resultados;
    }

    private void validarDatos(Receta receta) {
        if (receta == null ||
                receta.getNombre() == null ||
                receta.getNombre().isBlank() ||
                receta.getTipo() == null ||
                receta.getTipo().isBlank() ||
                receta.getDificultad() == null ||
                receta.getDificultad().isBlank() ||
                receta.getPreparacion() == null ||
                receta.getPreparacion().isBlank()) {

            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Nombre, tipo, dificultad y preparación son obligatorios"
            );
        }

        receta.setNombre(receta.getNombre().trim());
        receta.setTipo(receta.getTipo().trim());
        receta.setDificultad(receta.getDificultad().trim());
        receta.setPreparacion(receta.getPreparacion().trim());
    }
}
