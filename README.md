# Sistema Escolar y Gestión de Empresa — Proyecto SQL

Proyecto académico que modela dos sistemas independientes usando dos motores de base de datos distintos, con el objetivo de demostrar el uso de **Oracle Database** para modelado orientado a objetos y **MySQL** para diseño relacional clásico.

---

## Motores utilizados

| Motor | Versión recomendada | Parte del proyecto |
|---|---|---|
| Oracle Database | 19c o superior | Partes 1 y 3 |
| MySQL | 8.0 o superior | Parte 2 |

> Se usaron dos motores distintos de forma intencional: Oracle soporta tipos de objeto, herencia y referencias (REF) de forma nativa, funcionalidades que MySQL no implementa. La parte relacional se desarrolló en MySQL para contrastar ambos enfoques.

---

## Estructura del proyecto

```
/
├── 1.sql   -- Definición de tipos de objeto en Oracle (Persona, Profesor, Alumno, Asignatura)
├── 2.sql   -- Base de datos relacional de empresa en MySQL (Departamentos, Empleados, Vistas)
├── 3.sql   -- Tablas de objetos, relaciones y datos en Oracle (depende de 1.sql)
└── README.md
```

---

## Parte 1 — Tipos de objeto en Oracle (`1.sql`)

Define una jerarquía de tipos de objeto con herencia:

- `Persona_t` — tipo base con DNI y nombre, encapsula atributos con getters
- `Profesor_t` — hereda de `Persona_t`, agrega número de cuenta
- `Alumno_t` — hereda de `Persona_t`, agrega edad
- `Asignatura_t` — tipo independiente con código y nombre

**Conceptos aplicados:** herencia (`UNDER`), encapsulación por convención, `MEMBER FUNCTION`, `NOT FINAL`.

### Ejecución

Ejecutar en Oracle SQL*Plus o SQL Developer:

```sql
@1.sql
```

No genera datos visibles, solo define los tipos. Verificar con:

```sql
SELECT type_name FROM user_types;
```

---

## Parte 2 — Base de datos relacional en MySQL (`2.sql`)

Modela una empresa con 7 departamentos y 21 empleados distribuidos entre ellos.

**Incluye:**
- Tablas `Departamentos` y `Empleados` con llave foránea y restricciones
- 3 vistas:
  - `vw_empleados_detalle` — todos los empleados con su departamento
  - `vw_empleados_ventas_produccion` — filtro por departamento
  - `vw_empleados_salario_mayor_20000` — filtro por salario
- Inserción de datos adicionales al final para demostrar que las vistas se actualizan dinámicamente

**Conceptos aplicados:** DDL, DML, `FOREIGN KEY`, `ON UPDATE CASCADE`, `ON DELETE RESTRICT`, vistas (`VIEW`).

### Ejecución

Ejecutar completo en MySQL Workbench o terminal MySQL:

```bash
mysql -u root -p < 2.sql
```

El script crea la base de datos `Empresa_IERS` desde cero. Al final ejecuta tres `SELECT` para visualizar las vistas, luego inserta 2 empleados adicionales y vuelve a consultar `vw_empleados_salario_mayor_20000` para demostrar que la vista refleja los cambios en tiempo real.

---

## Parte 3 — Tablas de objetos y relaciones en Oracle (`3.sql`)

 **Requiere haber ejecutado `1.sql` primero en la misma sesión/esquema.**

Crea las tablas de objetos basadas en los tipos definidos en la Parte 1 y establece relaciones entre ellas usando referencias (`REF`).

**Incluye:**
- Tablas de objetos: `personas_tab`, `profesores_tab`, `alumnos_tab`, `asignaturas_tab`
- Tabla de relación `rel_alumno_asignatura` con referencias `REF` a alumno, asignatura y profesor
- Inserción de 3 profesores, 2 alumnos, 3 asignaturas
- 3 relaciones alumno-asignatura-profesor para el alumno `A001`

**Conceptos aplicados:** object tables (`OF`), `OBJECT IDENTIFIER IS PRIMARY KEY`, `REF`, `SCOPE IS`, `DEREF`.

### Ejecución paso a paso

**Paso 1** — Ejecutar primero si no se ha hecho:
```sql
@1.sql
```

**Paso 2** — Crear tablas e insertar datos:
```sql
@3.sql
```

**Paso 3** — Visualizar tablas base:
```sql
SELECT * FROM profesores_tab;
SELECT * FROM alumnos_tab;
SELECT * FROM asignaturas_tab;
```

**Paso 4** — Visualizar relaciones de forma legible con DEREF:
```sql
SELECT 
  DEREF(r.alumno).p_nombre_p     AS alumno,
  DEREF(r.asignatura).p_nombre_as AS asignatura,
  DEREF(r.profesor).p_nombre_p   AS profesor
FROM rel_alumno_asignatura r;
```

---

## Resultado esperado (Parte 3, Paso 4)

| alumno | asignatura | profesor |
|---|---|---|
| Iván Ruiz | Bases de Datos | Mario Pérez |
| Iván Ruiz | Programación | Laura Gómez |
| Iván Ruiz | Redes | Ana Torres |

---

## Notas

- Los atributos de los tipos Oracle usan el prefijo `p_` como convención de encapsulación. Oracle no implementa modificadores de acceso reales, por lo que esta convención es solo indicativa.
- El proyecto fue desarrollado con fines académicos para la materia de Bases de Datos Avanzadas.
