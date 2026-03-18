CREATE OR REPLACE TYPE Persona_t AS OBJECT (
  -- atributos encapsulados (privados por convención: prefijo p_)
  p_dni_p     VARCHAR2(20),
  p_nombre_p  VARCHAR2(80),

  MEMBER FUNCTION get_dni_p RETURN VARCHAR2,
  MEMBER FUNCTION get_nombre_p RETURN VARCHAR2
) NOT FINAL;
/

CREATE OR REPLACE TYPE BODY Persona_t AS
  MEMBER FUNCTION get_dni_p RETURN VARCHAR2 IS
  BEGIN
    RETURN p_dni_p;
  END;

  MEMBER FUNCTION get_nombre_p RETURN VARCHAR2 IS
  BEGIN
    RETURN p_nombre_p;
  END;
END;
/

-- 2.2 Objetos hijos: Profesor y Alumno
-- Heredan de Persona_t (UNDER)
-- Encapsulan sus atributos y exponen getters

CREATE OR REPLACE TYPE Profesor_t UNDER Persona_t (
  p_ncuenta_pr    VARCHAR2(20),
  MEMBER FUNCTION get_ncuenta_pr RETURN VARCHAR2
) NOT FINAL;
/

CREATE OR REPLACE TYPE BODY Profesor_t AS
  MEMBER FUNCTION get_ncuenta_pr RETURN VARCHAR2 IS
  BEGIN
    RETURN p_ncuenta_pr;
  END;
END;
/

CREATE OR REPLACE TYPE Alumno_t UNDER Persona_t (
  p_edad_a        NUMBER(3),
  MEMBER FUNCTION get_edad_a RETURN NUMBER
) NOT FINAL;
/

CREATE OR REPLACE TYPE BODY Alumno_t AS
  MEMBER FUNCTION get_edad_a RETURN NUMBER IS
  BEGIN
    RETURN p_edad_a;
  END;
END;
/

-- 2.3 Objeto Asignatura (no hereda)
-- Encapsula atributos y getters

CREATE OR REPLACE TYPE Asignatura_t AS OBJECT (
  p_codigo_a   VARCHAR2(20), 
  p_nombre_as  VARCHAR2(80), 

  MEMBER FUNCTION get_codigo_a RETURN VARCHAR2,
  MEMBER FUNCTION get_nombre_as RETURN VARCHAR2
) NOT FINAL;
/

CREATE OR REPLACE TYPE BODY Asignatura_t AS
  MEMBER FUNCTION get_codigo_a RETURN VARCHAR2 IS
  BEGIN
    RETURN p_codigo_a;
  END;

  MEMBER FUNCTION get_nombre_as RETURN VARCHAR2 IS
  BEGIN
    RETURN p_nombre_as;
  END;
END;
/
