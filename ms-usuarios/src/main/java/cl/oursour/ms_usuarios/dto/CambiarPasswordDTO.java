package cl.oursour.ms_usuarios.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record CambiarPasswordDTO(

    @NotBlank(message = "La contraseña actual es obligatoria")
    String passwordActual,

    @NotBlank(message = "La nueva contraseña es obligatoria")
    @Size(
        min = 8,
        max = 72,
        message = "La nueva contraseña debe tener entre 8 y 72 caracteres"
    )
    String passwordNueva,

    @NotBlank(message = "Debes confirmar la nueva contraseña")
    String confirmacionPassword
) {}