# BASE DE DATOS — Ejercicio 12: Red Social de Fotografías y Gestión de Interacciones

Trabajo práctico de Base de Datos (Universidad Champagnat). Este repositorio contiene todo el desarrollo del ejercicio 12: modelo entidad-relación, modelo relacional y normalización (1FN, 2FN y 3FN).

## Consigna


#### Contexto

Una startup tecnológica está diseñando la arquitectura conceptual de una nueva red social centrada en la compartición de contenido visual y artístico. El sistema debe soportar perfiles de usuario, publicaciones fotográficas con etiquetas temáticas, comentarios encadenados y un sistema de reacciones en tiempo real.


#### Consigna

Modelar mediante el MER la estructura de datos de la red social bajo los siguientes requerimientos:

Los usuarios se identifican por su nombre de usuario único (username), correo electrónico, contraseña, biografía y fecha de alta. Los usuarios pueden seguir a otros usuarios (relación de amistad o seguimiento unidireccional/bidireccional).

Las publicaciones consisten en fotografías subidas por un usuario. De cada publicación se registra su ID de publicación, URL del archivo de imagen, leyenda o descripción, y fecha y hora de publicación.

Una publicación puede estar asociada a múltiples etiquetas (hashtags) temáticas (ej. #photography, #sunset, #architecture). Una etiqueta se identifica por su nombre único y puede pertenecer a muchas publicaciones.

Los usuarios pueden realizar comentarios en las publicaciones. Cada comentario posee un ID de comentario, texto, fecha y hora de emisión. Asimismo, un comentario puede tener comentarios hijos (respuestas encadenadas en árbol).

Los usuarios pueden otorgar reacciones (ej. "Me gusta", "Me encanta", "Asombroso") a las publicaciones. Un usuario puede reaccionar una sola vez por publicación, y una publicación acumula múltiples reacciones de distintos usuarios.


#### Desarrollo requerido


Modelar la autorrelación recursiva en la entidad Usuario para representar el sistema de Seguidores / Seguidos.

Establecer la relación N:M entre Publicación y Etiqueta (Hashtag).

Diseñar la estructura de Comentarios, incorporando una autorrelación recursiva para soportar respuestas anidadas.

Resolver la relación N:M entre Usuario y Publicación para las Reacciones, asegurando que un usuario no pueda duplicar su reacción en una misma publicación.

## Estructura del repositorio

```
BASE_DE_DATOS_Ejercicio_12/
├── README.md
├── modelo-er/
│   ├── ejercicio_12.drawio        # diagrama editable (draw.io)
│   └── ejercicio_12.png           # exportación del diagrama
├── modelo-relacional/
│   ├── ejercicio_12_MR.xlsx               # modelo relacional
│   └── ejercicio_12_con_datos.xlsx        # modelo relacional con datos de ejemplo
└── normalizacion/
    ├── ejercicio_12_1FN.xlsx
    ├── ejercicio_12_2FN.xlsx
    └── ejercicio_12_3FN.xlsx
```

## Modelo entidad-relación

![Modelo entidad-relación del ejercicio 12](modelo-er/ejercicio_12.png)

Archivo editable: [`modelo-er/ejercicio_12.drawio`](modelo-er/ejercicio_12.drawio).

## Modelo relacional

Tablas del modelo relacional original, antes de normalizar (`(PK)` clave primaria, `(FK)` clave foránea, `(UNIQUE)` valor único):

- **USUARIO**: `Id_usuario(PK)`, `username(UNIQUE)`, `correo electronico(UNIQUE)`, `contraseña`, `biografia`, `fecha de alta`
- **SEGUIDOR**: `Id_seguidor(PK)`, `Id_usuario_seguidor(FK, PK)`, `Id_usuario_seguido(FK, PK)`, `fecha de seguimiento`
- **PUBLICACION**: `Id_publicacion(PK)`, `URL de la imagen`, `leyenda`, `fecha y hora de publicacion`, `tipo de archivo`, `visibilidad`, `Id_usuario(FK)`
- **USU-PUB**: `Id_usu-pub(PK)`, `Id_usuario(FK, PK)`, `Id_publicacion(FK, PK)`, `tipo de reaccion`, `fecha y hora`
- **ETIQUETA**: `Id_etiqueta(PK)`, `nombre`, `descripcion`, `fecha de creacion`, `cantidad de usos`
- **PUB-ETI**: `Id_pub-eti(PK)`, `Id_publicacion(FK, PK)`, `Id_etiqueta(FK, PK)`
- **COMENTARIO**: `Id_comentario(PK)`, `texto`, `fecha y hora de emision`, `estado`, `editado`, `Id_publicacion(FK)`, `Id_usuario(FK)`, `Id_comentario_padre(FK)`

Archivos: [`ejercicio_12_MR.xlsx`](modelo-relacional/ejercicio_12_MR.xlsx) y [`ejercicio_12_con_datos.xlsx`](modelo-relacional/ejercicio_12_con_datos.xlsx).

## Lógica relacional

Cada entidad se convierte en una tabla con su clave primaria. Las relaciones se representan así:

- **1:N / N:1**: la clave primaria del lado "uno" se copia como clave foránea (FK) en la tabla del lado "muchos".
- **1:1**: igual que 1:N, pero la FK lleva restricción UNIQUE.
- **N:M**: se crea una tabla intermedia cuyas FK forman una clave compuesta, junto con una clave propia que se identifica por esa combinación.

Relaciones del modelo final (3FN):

- `USUARIO_SEGUIDOR` ↔ `USUARIO_SEGUIDO`: relación **N:M**, resuelta con la tabla intermedia `SEGUIDOR` (sus FK forman la clave compuesta única).
- `PUBLICACION` → `USUARIO`: **N:1** (FK `id_usuario` en `PUBLICACION`).
- `USUARIO` ↔ `PUBLICACION`: relación **N:M**, resuelta con la tabla intermedia `USU-PUB` (sus FK forman la clave compuesta única).
- `PUBLICACION` ↔ `ETIQUETA`: relación **N:M**, resuelta con la tabla intermedia `PUB-ETI` (sus FK forman la clave compuesta única).
- `COMENTARIO` → `PUBLICACION`: **N:1** (FK `id_publicacion` en `COMENTARIO`).
- `COMENTARIO` → `USUARIO`: **N:1** (FK `id_usuario` en `COMENTARIO`).
- `COMENTARIO` → la entidad referida por `id_comentario_padre`: **N:1** (FK `id_comentario_padre` en `COMENTARIO`).

## Normalización

Los cambios se muestran etapa por etapa; cada etapa parte del resultado de la anterior.

### Primera forma normal (1FN)

Sin cambios respecto de la etapa anterior: el modelo ya cumplía esta forma normal.

### Segunda forma normal (2FN)

Sin cambios respecto de la etapa anterior: el modelo ya cumplía esta forma normal.

### Tercera forma normal (3FN)

- `ETIQUETA`: se quitan `cantidad de usos`

#### Modelo final en 3FN

- **USUARIO**: `Id_usuario(PK)`, `username(UNIQUE)`, `correo electronico(UNIQUE)`, `contraseña`, `biografia`, `fecha de alta`
- **SEGUIDOR**: `Id_seguidor(PK)`, `Id_usuario_seguidor(FK, PK)`, `Id_usuario_seguido(FK, PK)`, `fecha de seguimiento`
- **PUBLICACION**: `Id_publicacion(PK)`, `URL de la imagen`, `leyenda`, `fecha y hora de publicacion`, `tipo de archivo`, `visibilidad`, `Id_usuario(FK)`
- **USU-PUB**: `Id_usu-pub(PK)`, `Id_usuario(FK, PK)`, `Id_publicacion(FK, PK)`, `tipo de reaccion`, `fecha y hora`
- **ETIQUETA**: `Id_etiqueta(PK)`, `nombre`, `descripcion`, `fecha de creacion`
- **PUB-ETI**: `Id_pub-eti(PK)`, `Id_publicacion(FK, PK)`, `Id_etiqueta(FK, PK)`
- **COMENTARIO**: `Id_comentario(PK)`, `texto`, `fecha y hora de emision`, `estado`, `editado`, `Id_publicacion(FK)`, `Id_usuario(FK)`, `Id_comentario_padre(FK)`

Archivos: [`ejercicio_12_1FN.xlsx`](normalizacion/ejercicio_12_1FN.xlsx), [`ejercicio_12_2FN.xlsx`](normalizacion/ejercicio_12_2FN.xlsx), [`ejercicio_12_3FN.xlsx`](normalizacion/ejercicio_12_3FN.xlsx).
