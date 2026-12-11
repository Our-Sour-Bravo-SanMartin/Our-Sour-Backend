package cl.oursour.ms_comercial.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import cl.oursour.ms_comercial.model.Pedido;

public interface PedidoRepository extends JpaRepository<Pedido, Long> {

    List<Pedido> findByIdUsuarioOrderByFechaPedidoDescIdPedidoDesc(
        Long idUsuario
    );
}
