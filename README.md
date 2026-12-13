# MySQL - Prácticas y ejercicios

Repositorio destinado al aprendizaje y la práctica de **MySQL y bases de datos relacionales**.

Aquí se recopilan actividades, ejercicios prácticos, soluciones SQL y materiales complementarios utilizados durante las clases. El objetivo es avanzar progresivamente en el aprendizaje del lenguaje SQL, desde las consultas básicas hasta consuktas más avanzadas de MySQL.

---

## 📚 Objetivos del repositorio

- Practicar los conceptos fundamentales de bases de datos relacionales.
- Aprender a realizar consultas SQL de diferente complejidad.
- Trabajar con operaciones de inserción, modificación y eliminación de datos.
- Comprender y aplicar las relaciones entre tablas.
- Utilizar funciones de agregación, subconsultas y vistas.
- Aprender a crear y utilizar procedimientos almacenados.
- Desarrollar la capacidad de resolver problemas mediante consultas SQL.
- Mantener un registro del progreso y de los contenidos estudiados.

---

## 🗂️ Organización del repositorio

El repositorio está organizado en las siguientes carpetas:

| Carpeta | Descripción |
|---|---|
| `docs/` | Documentación general, guía de estudio, contenidos vistos y glosario. |
| `recursos/` | Scripts SQL, bases de datos y materiales complementarios. |
| `actividades/` | Enunciados de los ejercicios que deben resolverse. |
| `soluciones/` | Resoluciones TXT y/o SQL de las actividades. |

### Documentación (`docs/`)

Contiene información de consulta y seguimiento:

- Archivos PDF
- Archivos TXT
- Etc.

### Recursos (`recursos/`)

Contiene los archivos necesarios para realizar las prácticas.

Actualmente se utiliza la base de datos **`torneo`**, basada en un entorno competitivo de Valorant.

Los archivos SQL de esta carpeta permiten crear su estructura, cargar los datos y preparar el entorno de trabajo.

### Actividades (`actividades/`)

Contiene los enunciados organizados con dificultad progresiva.

Los enunciados incluyen el objetivo, la consigna y los temas involucrados, pero no necesariamente su resolución.

### Soluciones (`soluciones/`)

Contiene las resoluciones TXT y/o SQL de las actividades.

---

## 🛠️ Entorno de trabajo

Las prácticas se realizan utilizando:

- **Sistema gestor de bases de datos:** MySQL.
- **Versión de referencia:** MySQL 8.0.29.
- **Lenguaje:** SQL.
- **Entorno de administración:** MySQL Workbench u otra herramienta compatible.

Se recomienda trabajar sobre una base de datos local para poder ejecutar las consultas, comprobar los resultados y realizar modificaciones sin afectar otros entornos.

---

## 🗄️ Base de datos de práctica: torneo

La base de datos principal utilizada en los ejercicios es `torneo`.

Su temática está relacionada con un torneo competitivo de Valorant y permite trabajar con diferentes entidades y relaciones.

### Tablas principales

| Tabla | Descripción |
|---|---|
| `agentes` | Información de los agentes disponibles en Valorant. |
| `equipos` | Equipos participantes y sus regiones. |
| `jugadores` | Jugadores registrados y sus equipos. |
| `mapas` | Mapas disponibles para disputar partidas. |
| `partidas` | Información de las partidas disputadas. |
| `rondas` | Rondas correspondientes a cada partida. |
| `estadisticas_jugador_partida` | Estadísticas individuales de los jugadores en cada partida. |

### Relaciones principales

- Cada jugador pertenece a un equipo.
- Cada partida tiene dos equipos participantes.
- Cada partida se disputa en un mapa.
- Cada partida puede tener varias rondas.
- Cada registro de estadísticas pertenece a un jugador, una partida y un agente.

---

## 📖 Contenidos estudiados

Los contenidos se organizan progresivamente según su complejidad.

### 1. Fundamentos de SQL

- Estructura de una consulta SQL.
- `SELECT`.
- `FROM`.
- `WHERE`.
- `DISTINCT`.
- `ORDER BY`.
- `LIMIT`.

### 2. Manipulación de datos

- `INSERT INTO`.
- `UPDATE`.
- `DELETE`.
- Condiciones para modificar registros.
- Inserción de datos relacionados.

### 3. Modificación de estructuras

- `CREATE TABLE`.
- `ALTER TABLE`.
- `ADD COLUMN`.
- `DROP COLUMN`.
- Tipos de datos.
- Claves primarias y foráneas.

### 4. Relaciones y JOIN

- Relaciones entre tablas.
- `INNER JOIN`.
- `LEFT JOIN`.
- `RIGHT JOIN`.
- Alias de tablas.
- Unión de múltiples tablas.

### 5. Funciones de agregación

- `COUNT()`.
- `SUM()`.
- `AVG()`.
- `MIN()`.
- `MAX()`.
- `GROUP BY`.
- `HAVING`.

### 6. Consultas y condiciones

- Operadores lógicos y comparativos.
- Consultas con múltiples condiciones.
- Subconsultas.

### 7. Vistas

- `CREATE VIEW`.
- Consultas sobre vistas.
- `DROP VIEW`.

### 8. Procedimientos almacenados

- `CREATE PROCEDURE`.
- Parámetros de entrada (`IN`).
- `DELIMITER`.
- Ejecución mediante `CALL`.
- Eliminación mediante `DROP PROCEDURE`.

*Esta sección funciona como una guía general de contenidos. Los temas se irán marcando como estudiados a medida que se desarrollen.*

---

## 📝 Metodología de trabajo

Para aprovechar correctamente las actividades, se propone seguir este procedimiento:

1. Leer el enunciado completo y reconocer qué información se solicita.
2. Identificar las tablas y columnas necesarias.
3. Determinar si es necesario relacionar tablas mediante `JOIN`.
4. Escribir la consulta SQL en el entorno de trabajo.
5. Ejecutar la consulta y verificar que los resultados sean correctos.
6. Comparar la resolución con la solución de referencia cuando corresponda.
7. Corregir errores y guardar el trabajo realizado.
8. Actualizar el estado de la actividad.

### Recomendaciones

- Intentar resolver cada actividad antes de consultar su solución.
- No copiar consultas sin comprender su funcionamiento.
- Utilizar nombres claros para los alias de tablas.
- Mantener una indentación ordenada en las consultas.
- Comprobar los resultados después de realizar modificaciones en los datos.
- Consultar los temas anteriores cuando aparezcan dificultades.

---

## 🚀 Próximos contenidos

A medida que avance el aprendizaje, se incorporarán nuevas actividades relacionadas con:

- Subconsultas de mayor complejidad.
- Funciones y procedimientos almacenados.
- Triggers.
- Transacciones.
- Índices.
- Restricciones y validaciones.
- Consultas integradoras.
- Diseño y normalización de bases de datos.

---

## 📈 Progreso general

Este repositorio se encuentra en desarrollo continuo.

Los enunciados, soluciones y materiales se irán incorporando y actualizando a medida que se avance con las clases.

**Objetivo final:** que el alumno pueda diseñar, consultar, modificar y administrar bases de datos relacionales utilizando MySQL, aplicando correctamente los conceptos aprendidos a problemas prácticos.