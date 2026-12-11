package cl.oursour.ms_comercial.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.oauth2.server.resource.authentication.JwtAuthenticationConverter;
import org.springframework.security.oauth2.server.resource.authentication.JwtGrantedAuthoritiesConverter;
import org.springframework.security.web.SecurityFilterChain;

import jakarta.servlet.DispatcherType;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Bean
    public JwtAuthenticationConverter jwtAuthenticationConverter() {

        JwtGrantedAuthoritiesConverter roles =
            new JwtGrantedAuthoritiesConverter();

        roles.setAuthoritiesClaimName("rol");
        roles.setAuthorityPrefix("ROLE_");

        JwtAuthenticationConverter converter =
            new JwtAuthenticationConverter();

        converter.setJwtGrantedAuthoritiesConverter(roles);

        return converter;
    }

    @Bean
    public SecurityFilterChain securityFilterChain(
            HttpSecurity http,
            JwtAuthenticationConverter jwtAuthenticationConverter)
            throws Exception {

        http
            .csrf(AbstractHttpConfigurer::disable)

            .httpBasic(AbstractHttpConfigurer::disable)

            .formLogin(AbstractHttpConfigurer::disable)

            .sessionManagement(session ->
                session.sessionCreationPolicy(
                    SessionCreationPolicy.STATELESS
                )
            )

            .authorizeHttpRequests(auth -> auth

                .dispatcherTypeMatchers(DispatcherType.ERROR)
                    .permitAll()

                // Consultar el catálogo sin iniciar sesión
                .requestMatchers(
                    HttpMethod.GET,
                    "/comercial/productos",
                    "/comercial/productos/*",
                    "/comercial/receta-productos/*"
                ).permitAll()

                // Crear productos y asociaciones
                .requestMatchers(
                    HttpMethod.POST,
                    "/comercial/productos",
                    "/comercial/receta-productos"
                ).hasRole("ADMIN")

                // Actualizar productos
                .requestMatchers(
                    HttpMethod.PUT,
                    "/comercial/productos/*"
                ).hasRole("ADMIN")

                // Consultar los pedidos de la cuenta autenticada
                .requestMatchers(
                    HttpMethod.GET,
                    "/comercial/pedidos/mios"
                ).authenticated()

                // Consultar todos los pedidos
                .requestMatchers(
                    HttpMethod.GET,
                    "/comercial/pedidos"
                ).hasRole("ADMIN")

                // Carritos y detalles de pedidos
                .requestMatchers(
                    "/comercial/carritos",
                    "/comercial/carritos/**",
                    "/comercial/pedidos/*/detalle"
                ).authenticated()

                .anyRequest().denyAll()
            )

            .oauth2ResourceServer(oauth2 ->
                oauth2.jwt(jwt ->
                    jwt.jwtAuthenticationConverter(
                        jwtAuthenticationConverter
                    )
                )
            );

        return http.build();
    }
}