-- =========================================================
-- Local AI Agents
-- Seed data
--
-- Catálogo recuperado de la base de datos original
-- Tienda La Esquina.
--
-- Se conservan los identificadores, nombres, categorías,
-- precios y existencias recuperados del entorno académico.
-- =========================================================

BEGIN;

INSERT INTO public.productos (
    id,
    nombre,
    categoria,
    precio,
    stock,
    stock_minimo
)
VALUES
    (1, 'Arroz 500 g', 'Granos', 2900, 40, 10),
    (2, 'Aceite 1 L', 'Despensa', 11500, 12, 5),
    (3, 'Azúcar 1 kg', 'Despensa', 4800, 20, 8),
    (4, 'Panela 500 g', 'Despensa', 3200, 2, 6),
    (5, 'Café molido 250 g', 'Despensa', 9800, 9, 4),
    (6, 'Huevos cubeta x30', 'Lácteos y huevos', 17500, 3, 5),
    (7, 'Leche entera 1 L', 'Lácteos y huevos', 4600, 42, 10),
    (8, 'Queso costeño 500 g', 'Lácteos y huevos', 12000, 4, 4),
    (9, 'Pan tajado', 'Panadería', 6500, 10, 5),
    (10, 'Bollo de yuca', 'Panadería', 2500, 15, 8),
    (11, 'Gaseosa 1.5 L', 'Bebidas', 5200, 4, 10),
    (12, 'Agua 600 ml', 'Bebidas', 1800, 30, 12),
    (13, 'Jabón en barra', 'Aseo', 3500, 14, 6),
    (14, 'Papel higiénico x4', 'Aseo', 7900, 8, 5)

ON CONFLICT (id) DO NOTHING;

-- Sincroniza la secuencia después de insertar identificadores
-- explícitos para evitar colisiones en futuras inserciones.

SELECT setval(
    pg_get_serial_sequence('public.productos', 'id'),
    (SELECT MAX(id) FROM public.productos),
    true
);

COMMIT;