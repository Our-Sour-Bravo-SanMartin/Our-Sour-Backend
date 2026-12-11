package cl.oursour.ms_comercial.controller;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import cl.oursour.ms_comercial.model.Carrito;
import cl.oursour.ms_comercial.model.DetalleCarrito;
import cl.oursour.ms_comercial.model.DetallePedido;
import cl.oursour.ms_comercial.model.Pedido;
import cl.oursour.ms_comercial.model.Producto;
import cl.oursour.ms_comercial.model.RecetaProducto;
import cl.oursour.ms_comercial.service.ComercialService;

@RestController
@RequestMapping("/comercial")
public class ComercialController {

    private final ComercialService service;

    public ComercialController(ComercialService service) {
        this.service = service;
    }

    // PRODUCTOS

    @GetMapping("/productos")
    public List<Producto> listar() {
        return service.productos();
    }

    @GetMapping("/productos/{id}")
    public Producto producto(@PathVariable Long id) {
        return service.producto(id);
    }

    @PostMapping("/productos")
    @ResponseStatus(HttpStatus.CREATED)
    public Producto crear(@RequestBody Producto producto) {
        return service.guardarProducto(producto);
    }

    @PutMapping("/productos/{id}")
    public Producto actualizar(
            @PathVariable Long id,
            @RequestBody Producto producto) {

        return service.actualizarProducto(id, producto);
    }

    // CARRITOS

    @PostMapping("/carritos")
    @ResponseStatus(HttpStatus.CREATED)
    public Carrito crearCarrito() {
        return service.crearCarrito();
    }

    @GetMapping("/carritos/{id}/detalle")
    public List<DetalleCarrito> contenido(@PathVariable Long id) {
        return service.contenido(id);
    }

    @PostMapping("/carritos/{id}/detalle")
    @ResponseStatus(HttpStatus.CREATED)
    public DetalleCarrito agregar(
            @PathVariable Long id,
            @RequestParam Long idProducto,
            @RequestParam int cantidad) {

        return service.agregar(id, idProducto, cantidad);
    }

    @PutMapping("/carritos/detalle/{id}")
    public DetalleCarrito actualizarCantidad(
            @PathVariable Long id,
            @RequestParam int cantidad) {

        return service.actualizarCantidad(id, cantidad);
    }

    @DeleteMapping("/carritos/detalle/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void quitar(@PathVariable Long id) {
        service.quitar(id);
    }

    @PostMapping("/carritos/{id}/confirmar")
    @ResponseStatus(HttpStatus.CREATED)
    public Pedido confirmar(@PathVariable Long id) {
        return service.confirmar(id);
    }

    // PEDIDOS

    @GetMapping("/pedidos")
    public List<Pedido> pedidos() {
        return service.pedidos();
    }

    @GetMapping("/pedidos/{id}/detalle")
    public List<DetallePedido> pedidoDetalles(@PathVariable Long id) {
        return service.detallesPedido(id);
    }

    // ASOCIACIONES ENTRE RECETAS Y PRODUCTOS

    @PostMapping("/receta-productos")
    @ResponseStatus(HttpStatus.CREATED)
    public RecetaProducto asociar(
            @RequestParam Long idReceta,
            @RequestParam Long idProducto) {

        return service.asociarReceta(idReceta, idProducto);
    }

    @GetMapping("/receta-productos/{idReceta}")
    public List<RecetaProducto> porReceta(@PathVariable Long idReceta) {
        return service.productosReceta(idReceta);
    }

    @GetMapping("/pedidos/mios")
    public List<Pedido> misPedidos() {
        return service.misPedidos();
    }
}