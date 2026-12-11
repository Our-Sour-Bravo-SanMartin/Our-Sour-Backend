package cl.oursour.ms_comercial.config;

import java.util.Base64;

import javax.crypto.SecretKey;
import javax.crypto.spec.SecretKeySpec;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.oauth2.jose.jws.MacAlgorithm;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.security.oauth2.jwt.JwtValidators;
import org.springframework.security.oauth2.jwt.NimbusJwtDecoder;

@Configuration
public class JwtConfig {

    @Bean
    public JwtDecoder jwtDecoder(
            @Value("${app.jwt.secret}") String secreto,
            @Value("${app.jwt.issuer}") String issuer) {

        byte[] bytes = Base64.getDecoder().decode(secreto);

        if (bytes.length < 32) {
            throw new IllegalArgumentException(
                "La clave JWT debe contener al menos 32 bytes"
            );
        }

        SecretKey clave = new SecretKeySpec(
            bytes,
            "HmacSHA256"
        );

        NimbusJwtDecoder decoder = NimbusJwtDecoder
            .withSecretKey(clave)
            .macAlgorithm(MacAlgorithm.HS256)
            .build();

        decoder.setJwtValidator(
            JwtValidators.createDefaultWithIssuer(issuer)
        );

        return decoder;
    }
}