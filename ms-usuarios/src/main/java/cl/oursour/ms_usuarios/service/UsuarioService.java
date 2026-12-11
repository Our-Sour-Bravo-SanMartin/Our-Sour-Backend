
package cl.oursour.ms_usuarios.service;

import java.util.List;
import java.util.Locale;

import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import cl.oursour.ms_usuarios.model.Usuario;
import cl.oursour.ms_usuarios.repository.UsuarioRepository;

@Service
public class UsuarioService {

    private final UsuarioRepository repository;
    private final PasswordEncoder passwordEncoder;

    public UsuarioService(
            UsuarioRepository repository,
            PasswordEncoder passwordEncoder) {

        this.repository = repository;
        this.passwordEncoder = passwordEncoder;
    }

    // 1. Registrar un cliente
    @Transactional
    public Usuario registrar(Usuario datos) {

        if (datos == null ||
                datos.getCorreo() == null ||
                datos.getCorreo().isBlank() ||
                datos.getPassword() == null ||
                datos.getPassword().length() < 8 ||
                datos.getNombre() == null ||
                datos.getNombre().isBlank() ||
                datos.getApellido() == null ||
                datos.getApellido().isBlank()) {

            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Datos incompletos o contraseña menor a 8 caracteres");
        }

        String correo = datos.getCorreo()
                .trim()
                .toLowerCase(Locale.ROOT);

        if (repository.existsByCorreoIgnoreCase(correo)) {
            throw new ResponseStatusException(
                HttpStatus.CONFLICT,
                "El correo ya está registrado");
        }

        Usuario usuario = new Usuario();

        usuario.setNombre(datos.getNombre().trim());
        usuario.setApellido(datos.getApellido().trim());
        usuario.setCorreo(correo);

        // Nunca guardar la contraseña original
        usuario.setPassword(
            passwordEncoder.encode(datos.getPassword())
        );

        // El registro público siempre crea clientes
        usuario.setRol("CLIENTE");
        usuario.setActivo(true);

        return repository.save(usuario);
    }

    // 2. Listar usuarios
    @Transactional(readOnly = true)
    public List<Usuario> listar() {
        return repository.findAll();
    }

    // 3. Buscar usuario por ID
    @Transactional(readOnly = true)
    public Usuario buscarPorId(Long id) {
        return repository.findById(id)
            .orElseThrow(() ->
                new ResponseStatusException(
                    HttpStatus.NOT_FOUND,
                    "Usuario no encontrado"));
    }

    // 4. Buscar usuario por correo
    @Transactional(readOnly = true)
    public Usuario buscarPorCorreo(String correo) {

        if (correo == null || correo.isBlank()) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Correo obligatorio");
        }

        return repository.findByCorreoIgnoreCase(
                correo.trim())
            .orElseThrow(() ->
                new ResponseStatusException(
                    HttpStatus.NOT_FOUND,
                    "Usuario no encontrado"));
    }

    // 5. Desactivar usuario
    @Transactional
    public void desactivar(Long id) {

        Usuario usuario = buscarPorId(id);
        usuario.setActivo(false);
        repository.save(usuario);
    }

    @Transactional
    public Usuario actualizarPerfil(
        String correo,
        String nombre,
        String apellido) {

    if (nombre == null || apellido == null) {
        throw new ResponseStatusException(
            HttpStatus.BAD_REQUEST,
            "Nombre y apellido son obligatorios"
        );
    }

    String nombreLimpio = nombre.trim();
    String apellidoLimpio = apellido.trim();

    if (nombreLimpio.isEmpty() || apellidoLimpio.isEmpty()) {
        throw new ResponseStatusException(
            HttpStatus.BAD_REQUEST,
            "Nombre y apellido son obligatorios"
        );
    }

    if (nombreLimpio.length() > 100 || apellidoLimpio.length() > 100) {
        throw new ResponseStatusException(
            HttpStatus.BAD_REQUEST,
            "Nombre y apellido deben tener como máximo 100 caracteres"
        );
    }

    Usuario usuario = buscarPorCorreo(correo);
    usuario.setNombre(nombreLimpio);
    usuario.setApellido(apellidoLimpio);

    return repository.save(usuario);
    }

    @Transactional
public void cambiarPassword(
        String correo,
        String passwordActual,
        String passwordNueva,
        String confirmacionPassword) {

    Usuario usuario = buscarPorCorreo(correo);

    if (!passwordEncoder.matches(
            passwordActual,
            usuario.getPassword())) {

        throw new ResponseStatusException(
            HttpStatus.BAD_REQUEST,
            "La contraseña actual es incorrecta"
        );
    }

    if (!passwordNueva.equals(confirmacionPassword)) {
        throw new ResponseStatusException(
            HttpStatus.BAD_REQUEST,
            "Las contraseñas nuevas no coinciden"
        );
    }

    if (passwordEncoder.matches(
            passwordNueva,
            usuario.getPassword())) {

        throw new ResponseStatusException(
            HttpStatus.BAD_REQUEST,
            "La nueva contraseña debe ser distinta de la actual"
        );
    }

    if (passwordNueva.getBytes(
            java.nio.charset.StandardCharsets.UTF_8).length > 72) {

        throw new ResponseStatusException(
            HttpStatus.BAD_REQUEST,
            "La nueva contraseña no puede superar 72 bytes"
        );
    }

        usuario.setPassword(
            passwordEncoder.encode(passwordNueva)
        );

        repository.save(usuario);
    }

}
