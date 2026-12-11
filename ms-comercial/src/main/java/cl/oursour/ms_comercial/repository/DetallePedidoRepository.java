package cl.oursour.ms_comercial.repository;
import cl.oursour.ms_comercial.model.*;
import org.springframework.data.jpa.repository.JpaRepository;
public interface DetallePedidoRepository extends JpaRepository<DetallePedido,Long> {
    java.util.List<DetallePedido> findByPedido_IdPedido(Long idPedido);
}
