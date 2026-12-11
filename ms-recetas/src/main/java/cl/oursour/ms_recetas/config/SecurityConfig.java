package cl.oursour.ms_recetas.config;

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

                // Consultas públicas del catálogo
                .requestMatchers(
                    HttpMethod.GET,
                    "/categorias",
                    "/categorias/**",
                    "/ingredientes",
                    "/ingredientes/**",
                    "/recetas",
                    "/recetas/**",
                    "/receta-ingredientes/**",
                    "/metricas-recetas/*/vistas",
                    "/imagenes/**"
                ).permitAll()

                // Recomendaciones con ingredientes enviados
                .requestMatchers(
                    HttpMethod.POST,
                    "/recetas/recomendar"
                ).permitAll()

                // Ingredientes personales del usuario
                .requestMatchers(
                    "/ingredientes-usuario",
                    "/ingredientes-usuario/**"
                ).authenticated()

                // Registrar una vista requiere autenticación
                .requestMatchers(
                    HttpMethod.POST,
                    "/metricas-recetas/*/vistas"
                ).authenticated()

                // Administración del catálogo
                .requestMatchers(
                    HttpMethod.POST,
                    "/categorias",
                    "/ingredientes",
                    "/recetas",
                    "/receta-ingredientes"
                ).hasRole("ADMIN")

                .requestMatchers(
                    HttpMethod.PUT,
                    "/categorias/*",
                    "/ingredientes/*",
                    "/recetas/*",
                    "/receta-ingredientes/*/*"
                ).hasRole("ADMIN")

                .requestMatchers(
                    HttpMethod.DELETE,
                    "/categorias/*",
                    "/ingredientes/*",
                    "/recetas/*",
                    "/receta-ingredientes/*/*"
                ).hasRole("ADMIN")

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