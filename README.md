# 🏥 Sistema de Gestión de Consultas Médicas - MySQL

Este proyecto consiste en el diseño y desarrollo de una base de datos relacional para gestionar la operación de un centro médico. Incluye la administración de médicos, especialidades, pacientes y el seguimiento de sus consultas.

## 📊 Estructura de la Base de Datos

La base de datos está compuesta por las siguientes tablas principales:

* **medico**: Información personal y profesional de los doctores.
* **paciente**: Registro de datos de contacto de los pacientes.
* **especialidad**: Catálogo de ramas médicas disponibles.
* **consulta**: Registro central de citas, diagnósticos y estados.
* **medico_especialidad**: Tabla intermedia que permite relaciones de muchos a muchos entre médicos y sus especialidades.

---

## 🚀 Consultas Clave Resueltas

El proyecto incluye un script SQL con 20 consultas de negocio, entre las que destacan:

1.  **Gestión de Citas**: Listado de consultas diarias y estados de citas ("Completada", "Pendiente").
2.  **Análisis de Personal**: Identificación de médicos con alta carga de pacientes (más de 10 distintos).
3.  **Reportes Especializados**:
    * Cálculo de promedios de atención.
    * Búsqueda de especialidades sin personal asignado.
    * Historial clínico detallado por paciente.

---

## 🛠️ Tecnologías Utilizadas

* **Motor de Base de Datos:** MySQL / MariaDB.
* **Gestor de BD:** Adminer / phpMyAdmin.
* **Lenguaje:** SQL (DML, DDL, DQL).

---

## 📖 Cómo utilizar este proyecto

1.  Carga el archivo del esquema (`.sql`) en tu gestor de base de datos favorito.
2.  Inserta los datos de prueba utilizando los scripts de inserción incluidos.
3.  Ejecuta el bloque de consultas para obtener los reportes detallados.

---

**Desarrollado por:** Felipe Corzo  
**Rol:** Junior Developer  
**Fecha:** Marzo 2026