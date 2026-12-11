package cl.oursour.ms_comercial.service;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import cl.oursour.ms_comercial.model.Carrito;
import cl.oursour.ms_comercial.model.DetalleCarrito;
import cl.oursour.ms_comercial.model.DetallePedido;
import cl.oursour.ms_comercial.model.Pedido;
import cl.oursour.ms_comercial.model.Producto;
import cl.oursour.ms_comercial.model.RecetaProducto;
import cl.oursour.ms_comercial.model.RecetaProductoId;
import cl.oursour.ms_comercial.repository.CarritoRepository;
import cl.oursour.ms_comercial.repository.DetalleCarritoRepository;
import cl.oursour.ms_comercial.repository.DetallePedidoRepository;
import cl.oursour.ms_comercial.repository.PedidoRepository;
import cl.oursour.ms_comercial.repository.ProductoRepository;
import cl.oursour.ms_comercial.repository.RecetaProductoRepository;

@Service
public class ComercialService {

    private final ProductoRepository productos;
    private final CarritoRepository carritos;
    private final DetalleCarritoRepository detalles;
    private final PedidoRepository pedidos;
    private final DetallePedidoRepository detallesPedido;
    private final RecetaProductoRepository recetaProducto;
    private final UsuarioAutenticado usuarioAutenticado;

    public ComercialService(
        ProductoRepository productos,
        CarritoRepository carritos,
        DetalleCarritoRepository detalles,
        PedidoRepository pedidos,
        DetallePedidoRepository detallesPedido,
        RecetaProductoRepository recetaProducto,
        UsuarioAutenticado usuarioAutenticado) {

    this.productos = productos;
    this.carritos = carritos;
    this.detalles = detalles;
    this.pedidos = pedidos;
    this.detallesPedido = detallesPedido;
    this.recetaProducto = recetaProducto;
    this.usuarioAutenticado = usuarioAutenticado;

    }

    // Productos

    @Transactional(readOnly = true)
    public List<Producto> productos() {
        return productos.findAll();
    }

    @Transactional(readOnly = true)
    public Producto producto(Long id) {
        return productos.findById(id)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND,
                "Producto no encontrado"
            ));
    }

    @Transactional
    public Producto guardarProducto(Producto producto) {
        validarProducto(producto);
        producto.setIdProducto(null);

        return productos.save(producto);
    }

    @Transactional
    public Producto actualizarProducto(Long id, Producto datos) {
        Producto producto = producto(id);
        validarProducto(datos);

        producto.setNombre(datos.getNombre());
        producto.setDescripcion(datos.getDescripcion());
        producto.setPrecio(datos.getPrecio());
        producto.setStock(datos.getStock());
        producto.setImagenUrl(datos.getImagenUrl());

        return productos.save(producto);
    }

    private void validarProducto(Producto producto) {
        if (producto == null ||
                producto.getNombre() == null ||
                producto.getNombre().isBlank() ||
                producto.getPrecio() == null ||
                producto.getPrecio().signum() < 0 ||
                producto.getStock() == null ||
                producto.getStock() < 0) {

            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Nombre, precio y stock válidos son obligatorios"
            );
        }
    }

    // Carritos

    @Transactional
    public Carrito crearCarrito() {
        Long idUsuario = usuarioAutenticado.obtenerId();

        return carritos
            .findFirstByIdUsuarioOrderByIdCarritoDesc(idUsuario)
            .orElseGet(() -> {
                Carrito carrito = new Carrito();
                carrito.setIdUsuario(idUsuario);

                return carritos.save(carrito);
            });
    }

    @Transactional(readOnly = true)
    public List<DetalleCarrito> contenido(Long idCarrito) {

        buscarCarritoPropio(idCarrito);

        return detalles.findByCarrito_IdCarrito(idCarrito);
    }

    @Transactional
    public DetalleCarrito agregar(
            Long idCarrito,
            Long idProducto,
            int cantidad) {

        if (cantidad <= 0) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "La cantidad debe ser positiva"
            );
        }

        Carrito carrito = buscarCarritoPropio(idCarrito);

        Producto producto = producto(idProducto);

        List<DetalleCarrito> existentes =
            detalles.findByCarrito_IdCarritoAndProducto_IdProducto(
                idCarrito,
                idProducto
            );

        long cantidadTotal = cantidad;

        for (DetalleCarrito detalle : existentes) {
            cantidadTotal += detalle.getCantidad();
        }

        if (cantidadTotal > producto.getStock()) {
            throw new ResponseStatusException(
                HttpStatus.CONFLICT,
                "Stock insuficiente para la cantidad total"
            );
        }

        DetalleCarrito detalle;

        if (existentes.isEmpty()) {
            detalle = new DetalleCarrito();
            detalle.setCarrito(carrito);
            detalle.setProducto(producto);
        } else {
            detalle = existentes.get(0);

            // Consolidar posibles filas repetidas de versiones anteriores.
            detalles.deleteAll(
                existentes.subList(1, existentes.size())
            );
        }

        detalle.setCantidad((int) cantidadTotal);

        return detalles.save(detalle);
    }

    @Transactional
    public DetalleCarrito actualizarCantidad(
        Long idDetalle,
        int cantidad) {

        if (cantidad <= 0) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "La cantidad debe ser positiva"
            );
        }

        DetalleCarrito detalle = detalles.findById(idDetalle)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND,
                "Detalle no encontrado"
            ));
        
        buscarCarritoPropio(
            detalle.getCarrito().getIdCarrito()
            );

        if (cantidad > detalle.getProducto().getStock()) {
            throw new ResponseStatusException(
                HttpStatus.CONFLICT,
                "Stock insuficiente para la cantidad solicitada"
            );
        }

        detalle.setCantidad(cantidad);

        return detalles.save(detalle);
    }

    @Transactional
    public void quitar(Long idDetalle) {

        DetalleCarrito detalle = detalles.findById(idDetalle)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND,
            "Detalle no encontrado"
            ));

        buscarCarritoPropio(
            detalle.getCarrito().getIdCarrito()
        );

        detalles.delete(detalle);
    }

    // Confirmación de compra

    @Transactional
    public Pedido confirmar(Long idCarrito) {
        Carrito carrito = buscarCarritoPropio(idCarrito);

        List<DetalleCarrito> items =
            detalles.findByCarrito_IdCarrito(idCarrito);

        if (items.isEmpty()) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Carrito vacío"
            );
        }

        // Agrupar cantidades por producto para validar el stock total.
        Map<Long, Integer> cantidades = new HashMap<>();

        for (DetalleCarrito detalle : items) {
            cantidades.merge(
                detalle.getProducto().getIdProducto(),
                detalle.getCantidad(),
                Integer::sum
            );
        }

        for (Map.Entry<Long, Integer> entrada : cantidades.entrySet()) {
            Producto producto = producto(entrada.getKey());

            if (producto.getStock() < entrada.getValue()) {
                throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "Stock insuficiente: " + producto.getNombre()
                );
            }
        }

        BigDecimal total = BigDecimal.ZERO;

        for (DetalleCarrito detalle : items) {
            BigDecimal subtotal = detalle.getProducto()
                .getPrecio()
                .multiply(BigDecimal.valueOf(detalle.getCantidad()));

            total = total.add(subtotal);
        }

        Pedido pedido = new Pedido();
        pedido.setIdUsuario(carrito.getIdUsuario());
        pedido.setEstado("CONFIRMADO");
        pedido.setMontoTotal(total);

        pedido = pedidos.save(pedido);

        // Guardar el precio unitario utilizado en la compra.
        for (DetalleCarrito detalle : items) {
            Producto producto = producto(
                detalle.getProducto().getIdProducto()
            );

            DetallePedido detallePedido = new DetallePedido();
            detallePedido.setPedido(pedido);
            detallePedido.setProducto(producto);
            detallePedido.setCantidad(detalle.getCantidad());
            detallePedido.setPrecioUnitario(producto.getPrecio());

            detallesPedido.save(detallePedido);
        }

        for (Map.Entry<Long, Integer> entrada : cantidades.entrySet()) {
            Producto producto = producto(entrada.getKey());

            producto.setStock(
                producto.getStock() - entrada.getValue()
            );

            productos.save(producto);
        }

        detalles.deleteAll(items);

        return pedido;
    }

    // Consulta de pedidos

    @Transactional(readOnly = true)
    public List<Pedido> pedidos() {
        return pedidos.findAll();
    }

    @Transactional(readOnly = true)
    public List<DetallePedido> detallesPedido(Long idPedido) {

        Long idUsuario = usuarioAutenticado.obtenerId();

        Pedido pedido = pedidos.findById(idPedido)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND,
                "Pedido no encontrado"
            ));

        if (!idUsuario.equals(pedido.getIdUsuario())) {
            throw new ResponseStatusException(
                HttpStatus.FORBIDDEN,
                "No tienes permiso para acceder a este pedido"
            );
        }

        return detallesPedido.findByPedido_IdPedido(idPedido);
    }

    // Productos asociados a recetas

    @Transactional
    public RecetaProducto asociarReceta(
            Long idReceta,
            Long idProducto) {

        Producto producto = producto(idProducto);

        RecetaProducto asociacion = new RecetaProducto();
        asociacion.setId(
            new RecetaProductoId(idReceta, idProducto)
        );
        asociacion.setProducto(producto);

        return recetaProducto.save(asociacion);
    }

    @Transactional(readOnly = true)
    public List<RecetaProducto> productosReceta(Long idReceta) {
        return recetaProducto.findById_IdReceta(idReceta);
    }

    private Carrito buscarCarritoPropio(Long idCarrito) {

    Long idUsuario = usuarioAutenticado.obtenerId();

    Carrito carrito = carritos.findById(idCarrito)
        .orElseThrow(() -> new ResponseStatusException(
            HttpStatus.NOT_FOUND,
            "Carrito no existe"
        ));

    if (!idUsuario.equals(carrito.getIdUsuario())) {
        throw new ResponseStatusException(
            HttpStatus.FORBIDDEN,
            "No tienes permiso para acceder a este carrito"
        );
    }

    return carrito;
    }

    @Transactional(readOnly = true)
    public List<Pedido> misPedidos() {
        Long idUsuario = usuarioAutenticado.obtenerId();

        return pedidos
            .findByIdUsuarioOrderByFechaPedidoDescIdPedidoDesc(idUsuario);
    }
}
