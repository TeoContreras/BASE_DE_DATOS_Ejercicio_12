-- Ejercicio 12 - Tablas en 3FN pasadas a SQLite
-- Generado a partir de ejercicio_12_3FN.xlsx
-- Uso: sqlite3 ejercicio_12.db < ejercicio_12.sql

PRAGMA foreign_keys = ON;

-- Borrado en orden inverso para poder re-ejecutar el script
DROP TABLE IF EXISTS comentario;
DROP TABLE IF EXISTS pub_eti;
DROP TABLE IF EXISTS etiqueta;
DROP TABLE IF EXISTS usu_pub;
DROP TABLE IF EXISTS publicacion;
DROP TABLE IF EXISTS seguidor;
DROP TABLE IF EXISTS usuario;

-- ===================== CREACION DE TABLAS =====================
CREATE TABLE usuario (
    id_usuario TEXT PRIMARY KEY,
    username TEXT UNIQUE,
    correo_electronico TEXT UNIQUE,
    contrasena TEXT,
    biografia TEXT,
    fecha_de_alta TEXT
);

CREATE TABLE seguidor (
    id_seguidor TEXT PRIMARY KEY,
    id_usuario_seguidor TEXT NOT NULL,
    id_usuario_seguido TEXT NOT NULL,
    fecha_de_seguimiento TEXT,
    UNIQUE (id_usuario_seguidor, id_usuario_seguido),
    FOREIGN KEY (id_usuario_seguidor) REFERENCES usuario(id_usuario),
    FOREIGN KEY (id_usuario_seguido) REFERENCES usuario(id_usuario)
);

CREATE TABLE publicacion (
    id_publicacion TEXT PRIMARY KEY,
    url_de_la_imagen TEXT,
    leyenda TEXT,
    fecha_y_hora_de_publicacion TEXT,
    tipo_de_archivo TEXT,
    visibilidad TEXT,
    id_usuario TEXT NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

CREATE TABLE usu_pub (
    id_usu_pub TEXT PRIMARY KEY,
    id_usuario TEXT NOT NULL,
    id_publicacion TEXT NOT NULL,
    tipo_de_reaccion TEXT,
    fecha_y_hora TEXT,
    UNIQUE (id_usuario, id_publicacion),
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
    FOREIGN KEY (id_publicacion) REFERENCES publicacion(id_publicacion)
);

CREATE TABLE etiqueta (
    id_etiqueta TEXT PRIMARY KEY,
    nombre TEXT,
    descripcion TEXT,
    fecha_de_creacion TEXT
);

CREATE TABLE pub_eti (
    id_pub_eti TEXT PRIMARY KEY,
    id_publicacion TEXT NOT NULL,
    id_etiqueta TEXT NOT NULL,
    UNIQUE (id_publicacion, id_etiqueta),
    FOREIGN KEY (id_publicacion) REFERENCES publicacion(id_publicacion),
    FOREIGN KEY (id_etiqueta) REFERENCES etiqueta(id_etiqueta)
);

CREATE TABLE comentario (
    id_comentario TEXT PRIMARY KEY,
    texto TEXT,
    fecha_y_hora_de_emision TEXT,
    estado TEXT,
    editado TEXT,
    id_publicacion TEXT NOT NULL,
    id_usuario TEXT NOT NULL,
    id_comentario_padre TEXT,
    FOREIGN KEY (id_publicacion) REFERENCES publicacion(id_publicacion),
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
    FOREIGN KEY (id_comentario_padre) REFERENCES comentario(id_comentario)
);

-- ===================== CARGA DE DATOS =====================
INSERT INTO usuario (id_usuario, username, correo_electronico, contrasena, biografia, fecha_de_alta) VALUES
    ('US001', 'sofi_ledesma', 'sofia.ledesma@mail.com', 'bc23fef00d7d63210ecae996444fbf429f8900b62aec2355ddf8fd52407016cc', 'Amante de los viajes y la fotografía.', '2025-03-12'),
    ('US002', 'tomi.bravo', 'tomas.bravo@mail.com', '914b360a9c3f3826ccdf4f1929af690c3e64360a535b9a0041e3700cf3d99497', 'Cocinero aficionado. Siempre probando recetas nuevas.', '2025-05-20'),
    ('US003', 'vale_rojas', 'valentina.rojas@mail.com', 'ec25de4f3057e94801aab8e38eab876f48831468389449a514f3cddea3f04747', 'Senderismo, montañas y buen café.', '2025-08-02'),
    ('US004', 'mati_cabrera', 'matias.cabrera@mail.com', '643e69a57690c5f526988d5607671baaaa9d5e930526b7a7268219b7e11cbfe7', 'Música en vivo todos los fines de semana.', '2025-11-15'),
    ('US005', 'lu_peralta', 'lucia.peralta@mail.com', 'f2483bdf5a153c61b04f7ad6b236014ce57ee0b4e88a8e167aebe1c3dbf53325', 'Diseñadora gráfica y amante de los perros.', '2026-01-09');

INSERT INTO seguidor (id_seguidor, id_usuario_seguidor, id_usuario_seguido, fecha_de_seguimiento) VALUES
    ('SG001', 'US001', 'US002', '2025-06-01'),
    ('SG002', 'US002', 'US003', '2025-09-10'),
    ('SG003', 'US003', 'US001', '2025-10-05'),
    ('SG004', 'US004', 'US001', '2025-12-01'),
    ('SG005', 'US005', 'US002', '2026-02-14');

INSERT INTO publicacion (id_publicacion, url_de_la_imagen, leyenda, fecha_y_hora_de_publicacion, tipo_de_archivo, visibilidad, id_usuario) VALUES
    ('PB001', 'https://fotos.ejemplo.com/pub/pb001.jpg', 'Atardecer en el Cañón del Atuel', '2026-10-03 18:20', 'JPG', 'Pública', 'US001'),
    ('PB002', 'https://fotos.ejemplo.com/pub/pb002.jpg', 'Probando una nueva receta de empanadas mendocinas', '2026-10-10 13:05', 'JPG', 'Solo seguidores', 'US002'),
    ('PB003', 'https://fotos.ejemplo.com/pub/pb003.jpg', 'Cumbre lograda en el cerro Arco', '2026-10-17 09:40', 'JPG', 'Pública', 'US003'),
    ('PB004', 'https://fotos.ejemplo.com/pub/pb004.mp4', 'Recital increíble anoche', '2026-10-24 22:15', 'MP4', 'Pública', 'US004'),
    ('PB005', 'https://fotos.ejemplo.com/pub/pb005.png', 'Mi nuevo proyecto de ilustración', '2026-11-01 16:30', 'PNG', 'Pública', 'US005');

INSERT INTO usu_pub (id_usu_pub, id_usuario, id_publicacion, tipo_de_reaccion, fecha_y_hora) VALUES
    ('UP001', 'US002', 'PB001', 'Me gusta', '2026-10-03 19:00'),
    ('UP002', 'US001', 'PB002', 'Me encanta', '2026-10-10 14:30'),
    ('UP003', 'US001', 'PB003', 'Me divierte', '2026-10-17 11:00'),
    ('UP004', 'US005', 'PB002', 'Me gusta', '2026-10-11 09:15'),
    ('UP005', 'US003', 'PB004', 'Me asombra', '2026-10-25 08:45');

INSERT INTO etiqueta (id_etiqueta, nombre, descripcion, fecha_de_creacion) VALUES
    ('ET001', 'viajes', 'Fotos y relatos de viajes y escapadas', '2025-03-15'),
    ('ET002', 'gastronomia', 'Recetas, comidas y restaurantes', '2025-05-22'),
    ('ET003', 'naturaleza', 'Paisajes, montañas y vida al aire libre', '2025-08-05'),
    ('ET004', 'musica', 'Recitales, bandas y música en vivo', '2025-11-18'),
    ('ET005', 'diseno', 'Ilustración, diseño gráfico y creatividad', '2026-01-12');

INSERT INTO pub_eti (id_pub_eti, id_publicacion, id_etiqueta) VALUES
    ('PE001', 'PB001', 'ET001'),
    ('PE002', 'PB002', 'ET002'),
    ('PE003', 'PB003', 'ET003'),
    ('PE004', 'PB004', 'ET004'),
    ('PE005', 'PB005', 'ET005');

INSERT INTO comentario (id_comentario, texto, fecha_y_hora_de_emision, estado, editado, id_publicacion, id_usuario, id_comentario_padre) VALUES
    ('CM001', '¡Qué paisaje espectacular! Tengo que ir.', '2026-10-03 20:10', 'Visible', 'No', 'PB001', 'US002', NULL),
    ('CM003', 'Qué ganas de hacer esa caminata.', '2026-10-17 12:15', 'Visible', 'Sí', 'PB003', 'US001', NULL),
    ('CM004', 'Qué noche, no me lo perdí por nada.', '2026-10-25 09:00', 'Visible', 'No', 'PB004', 'US003', NULL),
    ('CM002', '¡Te lo recomiendo, el camino es hermoso!', '2026-10-03 21:30', 'Visible', 'No', 'PB001', 'US001', 'CM001'),
    ('CM005', '¡Fue una noche inolvidable!', '2026-10-25 10:20', 'Visible', 'No', 'PB004', 'US004', 'CM004');
