# Actividad 3 · El territorio en datos

**Bases de Datos · MySQL · Entrega individual**

## Identificación del grupo y entrega

- **Estudiante:** Sinisterra Paredes Yenifer Paola
- **Grupo:** Grupo 03
- **Integrantes del equipo:**
  - Valdelamar Celorio Harvey Hernando
  - Sinisterra Paredes Yenifer Paola
  - Castro Olaya Sandra Nahomy
- **Script SQL completo:** [actividad-3.sql](./actividad-3.sql)

---

## Evidencias · Consultas sobre la carga original

| Punto | Requerimiento | Evidencia |
| :--- | :--- | :--- |
| **Pregunta 1** | Identificar los países y territorios cuyo nombre termina en «ia». | [Ver captura](<./evidencias/Evidencia pregunta 1 BD.png>) |
| **Pregunta 2** | Presentar las ciudades del Valle del Cauca junto con el código internacional de su departamento (`CO-VAC`). | [Ver captura](<./evidencias/Evidencia pregunta 2 BD.png>) |
| **Pregunta 3** | Identificar los países y territorios que no tienen divisiones administrativas registradas. | [Ver captura](<./evidencias/Evidencia pregunta 3 BD.png>) |
| **Pregunta 4** | Identificar las divisiones administrativas colombianas cuya cantidad de ciudades supera el promedio nacional (incluyendo divisiones sin ciudades). | [Ver captura](<./evidencias/Evidencia pregunta 4 BD.png>) |

---

## Evidencias · Preparación común (Pasos C1 a C9)

| Paso(s) | Descripción de la operación | Evidencia |
| :--- | :--- | :--- |
| **Paso C1** | Agregar el atributo `poblacion` en `ciudad` (`INT UNSIGNED`, `CHECK >= 0`, permite `NULL`) y comprobar estructura. | [Ver captura](<./evidencias/Evidencia C1 BD.png>) |
| **Pasos C2, C3, C4, C5 y C6** | Agregar `superficie_km2`, `activo` y `anio_referencia` en `ciudad`; ampliar `nombre` a `VARCHAR(200)`; y crear y eliminar el atributo temporal `observaciones` en `departamento`. | [Ver captura](<./evidencias/Evidencia C2,3,4,5 y 6 BD.png>) |
| **Paso C7** | Actualizar población, superficie y año de referencia `2026` en las 10 ciudades de práctica sin alterar las demás. | [Ver captura](<./evidencias/Evidencia C7 BD.png>) |
| **Pasos C8 y C9** | Insertar en `departamento` «Zona de Pruebas» (`CO-ZPR`) y en `ciudad` «Puerto Laboratorio» y «Villa Ensayo» asociados a dicha zona. | [Ver captura](<./evidencias/Evidencia C8 y 9 BD.png>) |

---

## Evidencias · Análisis y operaciones de mantenimiento

| Punto(s) | Requerimiento | Evidencia |
| :--- | :--- | :--- |
| **Preguntas 5 y 6** | Identificar departamentos con población acumulada superior a 1.000.000 de habitantes y presentar el informe de calidad por continente sin duplicidades. | [Ver captura](<./evidencias/Evidencia pregunta 5 y 6 BD.png>) |
| **Pregunta 7** | Cambiar a `2027` el año de referencia de las ciudades del Valle del Cauca que tienen población y superficie conocidas. | [Ver captura](<./evidencias/Evidencia pregunta 7 BD.png>) |
| **Pregunta 8** | Retirar en copia desechable (`geografia_copia`) las divisiones de Ecuador sin ciudades asociadas, comprobar el resultado y restaurar la copia. | [Ver captura](<./evidencias/Evidencia copia BD.png>) |