-- OUR SOUR V8 / backend 3.0 | complemento de catálogo académico
-- Ejecutar después de restaurar oursour_respaldo.sql. No modifica ni borra registros existentes.
-- Ejecutar una vez, sin escrituras concurrentes. Reejecución por nombre y claves compuestas.
-- Preparaciones adaptadas, no transcripciones oficiales. Precios y stock ficticios.
-- Variantes alternativas no se exigen simultáneamente. Imágenes NULL por falta de URL individual verificada.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO oursour_recetas.categorias_receta (nombre, descripcion) SELECT 'Margaritas', 'Variantes de Margarita' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.categorias_receta WHERE nombre = 'Margaritas');
INSERT INTO oursour_recetas.categorias_receta (nombre, descripcion) SELECT 'Mocktails', 'Preparaciones sin alcohol' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.categorias_receta WHERE nombre = 'Mocktails');
INSERT INTO oursour_recetas.categorias_receta (nombre, descripcion) SELECT 'Sours', 'Preparaciones de perfil cítrico' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.categorias_receta WHERE nombre = 'Sours');
INSERT INTO oursour_recetas.categorias_receta (nombre, descripcion) SELECT 'Clásicos', 'Cócteles clásicos' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.categorias_receta WHERE nombre = 'Clásicos');
INSERT INTO oursour_recetas.categorias_receta (nombre, descripcion) SELECT 'Highballs', 'Cócteles largos' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.categorias_receta WHERE nombre = 'Highballs');

INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Agua', 'Bebidas' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Agua');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Agua con gas', 'Bebidas' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Agua con gas');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Albahaca', 'Hierbas' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Albahaca');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Amaretto', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Amaretto');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Apple Bourbon', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Apple Bourbon');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Bourbon', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Bourbon');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Destilado sin alcohol', 'Sin alcohol' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Destilado sin alcohol');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Fireball Whisky', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Fireball Whisky');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Gin', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Gin');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Ginger Ale', 'Bebidas' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Ginger Ale');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Ginger Beer', 'Bebidas' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Ginger Beer');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Hielo', 'Complementos' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Hielo');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Honey Bourbon', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Honey Bourbon');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Jugo de naranja', 'Jugos' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Jugo de naranja');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Jugo de pomelo', 'Jugos' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Jugo de pomelo');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Kombucha de frambuesa', 'Bebidas' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Kombucha de frambuesa');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Licor de naranja', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Licor de naranja');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Licor de sauco', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Licor de sauco');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Mango', 'Frutas' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Mango');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Menta', 'Hierbas' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Menta');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Our Sour Limón', 'Our Sour' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Our Sour Limón');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Our Sour Maqui', 'Our Sour' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Our Sour Maqui');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Our Sour Merkén', 'Our Sour' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Our Sour Merkén');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Pink soda', 'Bebidas' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Pink soda');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Pisco', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Pisco');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Ramazzotti Rosato', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Ramazzotti Rosato');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Ron blanco', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Ron blanco');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Sal', 'Complementos' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Sal');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Syrup Berries', 'Complementos' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Syrup Berries');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Syrup de alulosa', 'Complementos' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Syrup de alulosa');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Tajín', 'Complementos' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Tajín');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Tequila', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Tequila');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Té Elixir Dilmah', 'Bebidas' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Té Elixir Dilmah');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Vodka', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Vodka');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Vodka vainilla', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Vodka vainilla');
INSERT INTO oursour_recetas.ingredientes (nombre, categoria) SELECT 'Whisky', 'Destilados y licores' WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.ingredientes WHERE nombre = 'Whisky');

INSERT INTO oursour_comercial.productos_oursour (nombre, descripcion, precio, stock) SELECT 'Our Sour Limón', 'Mix Our Sour, sachet de 25 g. Precio y stock de demostración.', 3990, 30 WHERE NOT EXISTS (SELECT 1 FROM oursour_comercial.productos_oursour WHERE nombre = 'Our Sour Limón');
INSERT INTO oursour_comercial.productos_oursour (nombre, descripcion, precio, stock) SELECT 'Our Sour Maqui', 'Mix Our Sour, sachet de 25 g. Precio y stock de demostración.', 3990, 30 WHERE NOT EXISTS (SELECT 1 FROM oursour_comercial.productos_oursour WHERE nombre = 'Our Sour Maqui');
INSERT INTO oursour_comercial.productos_oursour (nombre, descripcion, precio, stock) SELECT 'Our Sour Merkén', 'Mix Our Sour, sachet de 25 g. Precio y stock de demostración.', 3990, 30 WHERE NOT EXISTS (SELECT 1 FROM oursour_comercial.productos_oursour WHERE nombre = 'Our Sour Merkén');

-- Our Margarita
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Our Margarita', 'Our Margarita: preparación con mix Our Sour Limón.', 'COCTEL', 'FACIL', 'Frio', 'Escarchar el vaso con sal. Agitar tequila, licor de naranja y mix disuelto con hielo; añadir jugo de naranja si se desea. Colar y servir. Alternativa de mix: Our Sour Merkén. La recomendación automática usa la variante principal.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Margaritas') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Our Margarita');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Tequila'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '30 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Licor de naranja'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml disuelto', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Limón'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '15 ml', 1
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Jugo de naranja'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '4–5 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, 'Para escarchar', 1
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Sal'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Limón')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Merkén')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Tea Sour
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Tea Sour', 'Tea Sour: preparación con mix Our Sour Limón.', 'MOCKTAIL', 'FACIL', 'Frio', 'Mezclar el destilado sin alcohol, el mix disuelto y el té. Agitar con hielo y servir en vaso corto. Alternativa de mix: Our Sour Maqui. La recomendación automática usa la variante principal.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Mocktails') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Tea Sour');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Destilado sin alcohol'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Tea Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml disuelto', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Limón'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Tea Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '30 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Té Elixir Dilmah'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Tea Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '4–5 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Tea Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Limón')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Tea Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Maqui')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Tea Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Electric Apple
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Electric Apple', 'Electric Apple: preparación con mix Our Sour Limón.', 'COCTEL', 'FACIL', 'Frio', 'Agitar los líquidos con hielo. Añadir syrup si se desea, colar y servir frío.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Sours') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Electric Apple');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Apple Bourbon'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Electric Apple')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '30 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Fireball Whisky'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Electric Apple')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml disuelto', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Limón'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Electric Apple')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '15 ml', 1
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Syrup de alulosa'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Electric Apple')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '4–5 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Electric Apple')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Limón')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Electric Apple')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Our Gin Sour
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Our Gin Sour', 'Our Gin Sour: preparación con mix Our Sour Limón.', 'COCTEL', 'FACIL', 'Frio', 'Agitar gin y mix disuelto con hielo. Añadir syrup si se desea y colar en copa flauta de 200 ml. Alternativa de mix: Our Sour Maqui o Our Sour Merkén. La recomendación automática usa la variante principal.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Sours') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Our Gin Sour');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '45–60 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Gin'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Gin Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml disuelto', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Limón'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Gin Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '15 ml', 1
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Syrup de alulosa'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Gin Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '4–5 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Gin Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Limón')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Gin Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Maqui')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Gin Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Merkén')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Gin Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Our Mojito
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Our Mojito', 'Our Mojito: preparación con mix Our Sour Limón.', 'COCTEL', 'FACIL', 'Frio', 'Presionar suavemente la menta en el vaso, incorporar ron y mix, añadir hielo picado y completar con agua con gas. Alternativa de mix: Our Sour Maqui. La recomendación automática usa la variante principal.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Clásicos') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Our Mojito');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Ron blanco'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Mojito')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml disuelto', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Limón'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Mojito')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '6–10 hojas', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Menta'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Mojito')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, 'Picado', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Mojito')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, 'Para completar', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Agua con gas'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Mojito')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Limón')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Mojito')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Maqui')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Mojito')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Cinnamon Highball
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Cinnamon Highball', 'Cinnamon Highball: preparación con mix Our Sour Limón.', 'COCTEL', 'FACIL', 'Frio', 'Mezclar bourbon, Fireball y mix en vaso con hielo. Completar con Ginger Ale y remover suavemente. Alternativa de mix: Our Sour Merkén. La recomendación automática usa la variante principal.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Highballs') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Cinnamon Highball');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Bourbon'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Cinnamon Highball')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '30 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Fireball Whisky'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Cinnamon Highball')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml disuelto', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Limón'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Cinnamon Highball')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '4–5 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Cinnamon Highball')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, 'Para completar', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Ginger Ale'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Cinnamon Highball')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Limón')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Cinnamon Highball')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Merkén')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Cinnamon Highball')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Pinkuchacha Sour
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Pinkuchacha Sour', 'Pinkuchacha Sour: preparación con mix Our Sour Maqui.', 'COCTEL', 'FACIL', 'Frio', 'Mezclar gin y mix con hielo. Completar con kombucha de frambuesa y pink soda.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Sours') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Pinkuchacha Sour');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '30–60 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Gin'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pinkuchacha Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml disuelto', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Maqui'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pinkuchacha Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, 'Para completar', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Kombucha de frambuesa'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pinkuchacha Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, 'Para completar', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Pink soda'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pinkuchacha Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '4–5 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pinkuchacha Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Maqui')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pinkuchacha Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Our Mule
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Our Mule', 'Our Mule: preparación con mix Our Sour Limón.', 'COCTEL', 'FACIL', 'Frio', 'Colocar hielo en jarra de cobre o vaso corto. Añadir pisco y mix disuelto; completar con Ginger Beer.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Highballs') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Our Mule');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Pisco'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Mule')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml disuelto', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Limón'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Mule')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '4–5 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Mule')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, 'Para completar', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Ginger Beer'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Mule')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Limón')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Mule')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Our Collins
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Our Collins', 'Our Collins: preparación con mix Our Sour Limón.', 'COCTEL', 'FACIL', 'Frio', 'Mezclar gin, mix disuelto y syrup en vaso con hielo. Completar con agua con gas. Alternativa de mix: Our Sour Maqui o Our Sour Merkén. La recomendación automática usa la variante principal.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Highballs') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Our Collins');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60–75 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Gin'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Collins')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml disuelto', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Limón'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Collins')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '30 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Syrup de alulosa'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Collins')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '4–5 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Collins')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, 'Para completar', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Agua con gas'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Collins')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Limón')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Collins')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Maqui')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Collins')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Merkén')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Collins')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Spicy Mango Margarita
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Spicy Mango Margarita', 'Spicy Mango Margarita: preparación con mix Our Sour Merkén.', 'COCTEL', 'MEDIA', 'Frio', 'Escarchar el vaso con sal. Licuar tequila, agua, mango, sachet y hielo; añadir syrup si se desea. Servir frío.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Margaritas') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Spicy Mango Margarita');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '210–240 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Tequila'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Spicy Mango Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '100 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Agua'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Spicy Mango Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '100–150 g', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Mango'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Spicy Mango Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '1 sachet (25 g)', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Merkén'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Spicy Mango Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '10 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Spicy Mango Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '15 ml', 1
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Syrup de alulosa'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Spicy Mango Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, 'Para escarchar', 1
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Sal'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Spicy Mango Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Merkén')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Spicy Mango Margarita')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Our Daiquiri Maqui
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Our Daiquiri Maqui', 'Our Daiquiri Maqui: preparación con mix Our Sour Maqui.', 'COCTEL', 'MEDIA', 'Frio', 'Licuar ron, agua, sachet, syrup y hielo hasta integrar. Servir frío.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Clásicos') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Our Daiquiri Maqui');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '220–250 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Ron blanco'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Daiquiri Maqui')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '100 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Agua'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Daiquiri Maqui')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '1 sachet (25 g)', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Maqui'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Daiquiri Maqui')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '15 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Syrup Berries'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Daiquiri Maqui')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '10 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Daiquiri Maqui')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Maqui')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Our Daiquiri Maqui')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Pisauco Sour Maqui
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Pisauco Sour Maqui', 'Pisauco Sour Maqui: preparación con mix Our Sour Maqui.', 'COCTEL', 'MEDIA', 'Frio', 'Licuar pisco, licor de sauco, agua, sachet y hielo. Servir frío.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Sours') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Pisauco Sour Maqui');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '200 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Pisco'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pisauco Sour Maqui')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '25–50 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Licor de sauco'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pisauco Sour Maqui')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '100 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Agua'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pisauco Sour Maqui')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '1 sachet (25 g)', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Maqui'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pisauco Sour Maqui')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '10 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pisauco Sour Maqui')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Maqui')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pisauco Sour Maqui')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Mexicillin
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Mexicillin', 'Mexicillin: preparación con mix Our Sour Limón.', 'COCTEL', 'FACIL', 'Frio', 'Agitar tequila, whisky y mix con hielo. Añadir syrup si se desea; servir y completar con Ginger Beer opcional. Alternativa de mix: Our Sour Merkén. La recomendación automática usa la variante principal.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Sours') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Mexicillin');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '45–60 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Tequila'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Mexicillin')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '30 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Whisky'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Mexicillin')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml disuelto', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Limón'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Mexicillin')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '15 ml', 1
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Syrup de alulosa'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Mexicillin')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '4–5 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Mexicillin')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, 'Para completar', 1
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Ginger Beer'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Mexicillin')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Limón')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Mexicillin')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Merkén')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Mexicillin')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Pisco Sour Albahaca
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Pisco Sour Albahaca', 'Pisco Sour Albahaca: preparación con mix Our Sour Limón.', 'COCTEL', 'MEDIA', 'Frio', 'Licuar pisco, agua, sachet, albahaca y hielo hasta integrar. Servir frío.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Sours') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Pisco Sour Albahaca');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '250 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Pisco'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pisco Sour Albahaca')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '100 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Agua'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pisco Sour Albahaca')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '1 sachet (25 g)', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Limón'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pisco Sour Albahaca')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '10 hojas', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Albahaca'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pisco Sour Albahaca')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '10 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pisco Sour Albahaca')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Limón')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Pisco Sour Albahaca')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Vodka Sour Vainilla
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Vodka Sour Vainilla', 'Vodka Sour Vainilla: preparación con mix Our Sour Limón.', 'COCTEL', 'MEDIA', 'Frio', 'Licuar los destilados, agua, sachet y hielo. Servir frío.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Sours') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Vodka Sour Vainilla');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '150 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Vodka vainilla'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Vodka Sour Vainilla')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '50 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Vodka'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Vodka Sour Vainilla')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '50 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Honey Bourbon'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Vodka Sour Vainilla')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '100 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Agua'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Vodka Sour Vainilla')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '1 sachet (25 g)', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Limón'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Vodka Sour Vainilla')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '10 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Vodka Sour Vainilla')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Limón')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Vodka Sour Vainilla')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Amaretto Sour
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Amaretto Sour', 'Amaretto Sour: preparación con mix Our Sour Merkén.', 'COCTEL', 'FACIL', 'Frio', 'Agitar amaretto, bourbon, mix y jugo con hielo. Colar y servir en vaso corto. Alternativa de mix: Our Sour Limón. La recomendación automática usa la variante principal.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Sours') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Amaretto Sour');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Amaretto'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Amaretto Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '30 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Bourbon'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Amaretto Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml disuelto', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Merkén'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Amaretto Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '30 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Jugo de naranja'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Amaretto Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '4–5 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Amaretto Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Merkén')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Amaretto Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Limón')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Amaretto Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Queltehue Sour
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Queltehue Sour', 'Queltehue Sour: preparación con mix Our Sour Merkén.', 'COCTEL', 'FACIL', 'Frio', 'Escarchar el vaso corto con Tajín. Mezclar tequila, Ramazzotti y mix con hielo; completar con jugo de pomelo. Alternativa de mix: Our Sour Limón. La recomendación automática usa la variante principal.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Sours') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Queltehue Sour');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '30 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Tequila'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Queltehue Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '30 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Ramazzotti Rosato'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Queltehue Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '60 ml disuelto', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Merkén'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Queltehue Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, 'Para completar', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Jugo de pomelo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Queltehue Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '4–5 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Queltehue Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, 'Para escarchar', 1
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Tajín'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Queltehue Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Merkén')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Queltehue Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Limón')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Queltehue Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

-- Italiano Sour
INSERT INTO oursour_recetas.recetas (nombre, descripcion, tipo, dificultad, temperatura_preparacion, instrucciones_pasos, id_categoria) SELECT 'Italiano Sour', 'Italiano Sour: preparación con mix Our Sour Merkén.', 'COCTEL', 'MEDIA', 'Frio', 'Licuar Ramazzotti, pisco, agua, sachet y hielo hasta integrar. Servir frío. Alternativa de mix: Our Sour Limón. La recomendación automática usa la variante principal.', (SELECT MIN(id_categoria) FROM oursour_recetas.categorias_receta WHERE nombre = 'Sours') WHERE NOT EXISTS (SELECT 1 FROM oursour_recetas.recetas WHERE nombre = 'Italiano Sour');
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '200 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Ramazzotti Rosato'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Italiano Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '100 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Pisco'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Italiano Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '200 ml', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Agua'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Italiano Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '1 sachet (25 g)', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Our Sour Merkén'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Italiano Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_recetas.detalle_receta_ingrediente (id_receta, id_ingrediente, cantidad, es_opcional)
SELECT r.id_receta, i.id_ingrediente, '12 cubos', 0
FROM oursour_recetas.recetas r JOIN oursour_recetas.ingredientes i ON i.nombre = 'Hielo'
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Italiano Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_recetas.detalle_receta_ingrediente x WHERE x.id_receta=r.id_receta AND x.id_ingrediente=i.id_ingrediente);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Merkén')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Italiano Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);
INSERT INTO oursour_comercial.receta_producto_oursour (id_receta, id_producto)
SELECT r.id_receta, p.id_producto FROM oursour_recetas.recetas r JOIN oursour_comercial.productos_oursour p ON p.id_producto = (SELECT MIN(p2.id_producto) FROM oursour_comercial.productos_oursour p2 WHERE p2.nombre = 'Our Sour Limón')
WHERE r.id_receta = (SELECT MIN(r2.id_receta) FROM oursour_recetas.recetas r2 WHERE r2.nombre = 'Italiano Sour')
AND NOT EXISTS (SELECT 1 FROM oursour_comercial.receta_producto_oursour x WHERE x.id_receta=r.id_receta AND x.id_producto=p.id_producto);

COMMIT;

-- Verificación de totales (incluye datos originales).
SELECT 'Categorías' AS Tabla, COUNT(*) AS Registros FROM oursour_recetas.categorias_receta
UNION ALL
SELECT 'Ingredientes' AS Tabla, COUNT(*) AS Registros FROM oursour_recetas.ingredientes
UNION ALL
SELECT 'Recetas' AS Tabla, COUNT(*) AS Registros FROM oursour_recetas.recetas
UNION ALL
SELECT 'Detalle recetas' AS Tabla, COUNT(*) AS Registros FROM oursour_recetas.detalle_receta_ingrediente
UNION ALL
SELECT 'Productos' AS Tabla, COUNT(*) AS Registros FROM oursour_comercial.productos_oursour
UNION ALL
SELECT 'Productos asociados' AS Tabla, COUNT(*) AS Registros FROM oursour_comercial.receta_producto_oursour;
