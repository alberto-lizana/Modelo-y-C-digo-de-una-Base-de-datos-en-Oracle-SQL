--============================================================================--
/* BORRAR TABLAS*/
/* El BEGIN-END PARA LOS DROP TABLES SE CREO CON FINES DE PODER PLEGAR Y 
   FACILITAR LA VISTA DEL CÓDIGO*/
--============================================================================--
BEGIN 
    --SE BORRA TABLA DESEMPENNO_ACADEMICO
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE DESEMPENNO_ACADEMICO CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    --SE BORRA TABLA DEPENDENCIA_EQUIPAMIENTO
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE DEPENDENCIA_EQUIPAMIENTO CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA DEPENDENCIA
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE DEPENDENCIA CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA SOLICITUD_OFERTA_ACADEMICA
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE SOLICITUD_OFERTA_ACADEMICA CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA DOCENTE
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE DOCENTE CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA ESTUDIANTE
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE ESTUDIANTE CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA AREA
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE AREA CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA EQUIPAMIENTO
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE EQUIPAMIENTO CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA ASIGNACION
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE ASIGNACION CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA TIPO_DEPENDENCIA
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE TIPO_DEPENDENCIA CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA OFERTA_ACADEMICA
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE OFERTA_ACADEMICA CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA PROGRAMA
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE PROGRAMA CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA JORNADA
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE JORNADA CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA MODALIDAD
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE MODALIDAD CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA SOLICITUD_ACREDITACION
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE SOLICITUD_ACREDITACION CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA CAMPUS
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE CAMPUS CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA PERSONA
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE PERSONA CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA INSTITUCION
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE INSTITUCION CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA DIRECCION
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE DIRECCION CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA COMUNA
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE COMUNA CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA PROVINCIA
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE PROVINCIA CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    
    -- SE BORRA TABLA REGION
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE REGION CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;
    
    -- SE BORRA TABLA DET_DESEMPENO_DOCENTE
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE DET_DESEMPENO_DOCENTE CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN 
            NULL;
    END;
    
    -- SE BORRA TABLA DET_EQUIPAMIENTO_DECLARADO;
    BEGIN
        EXECUTE IMMEDIATE 'DROP TABLE DET_EQUIPAMIENTO_DECLARADO CASCADE CONSTRAINTS PURGE';
    EXCEPTION
        WHEN OTHERS THEN 
            NULL;
    END;    
END;
/


--============================================================================--
/* DROP SEQUENCES */
--============================================================================--
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_region';
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_tipo_dependencia';
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_asignacion';
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_equipamiento';
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_modalidad';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

--============================================================================--
/*---- SECUENCIAS ----*/
--============================================================================--
CREATE SEQUENCE seq_region
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    MAXVALUE 9999
    NOCYCLE
    CACHE 20
    NOORDER;
/


CREATE SEQUENCE seq_tipo_dependencia
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    MAXVALUE 9999
    NOCYCLE
    CACHE 20
    NOORDER;
/


CREATE SEQUENCE seq_asignacion 
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    MAXVALUE 9999
    NOCYCLE
    CACHE 20
    NOORDER;
/


CREATE SEQUENCE seq_equipamiento
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    MAXVALUE 9999
    NOCYCLE
    CACHE 20
    NOORDER;
/


CREATE SEQUENCE seq_modalidad
    START WITH 15
    INCREMENT BY 15
    MINVALUE 15
    MAXVALUE 9990
    NOCYCLE
    CACHE 20
    NOORDER;
/


--============================================================================--
/*---- CREACIÓN DE TABLAS BASE ----*/
--============================================================================--
CREATE TABLE REGION (
    id NUMBER DEFAULT seq_region.NEXTVAL, 
    nombre VARCHAR2(75) NOT NULL,
    
    CONSTRAINT PK_REGION PRIMARY KEY(id),
    
    UNIQUE (nombre)
);
/


CREATE TABLE TIPO_DEPENDENCIA (
    id NUMBER DEFAULT seq_tipo_dependencia.NEXTVAL, 
    nombre VARCHAR2(75) NOT NULL, 
    
    CONSTRAINT PK_TIPO_DEPENDENCIA PRIMARY KEY(id),
    
    UNIQUE(nombre)
);
/


CREATE TABLE ASIGNACION (
    id NUMBER DEFAULT seq_asignacion.NEXTVAL, 
    nombre VARCHAR2(75)NOT NULL,
    
    CONSTRAINT PK_ASIGNACION PRIMARY KEY(id),
    
    UNIQUE(nombre)
);
/


CREATE TABLE EQUIPAMIENTO (
    id NUMBER DEFAULT seq_equipamiento.NEXTVAL, 
    nombre VARCHAR2(75) NOT NULL, 
    descripcion VARCHAR2(50),
    
    CONSTRAINT PK_EQUIPAMIENTO PRIMARY KEY(id),
    
    UNIQUE(nombre)
);
/


CREATE TABLE MODALIDAD (
    id NUMBER DEFAULT seq_modalidad.NEXTVAL,
    nombre VARCHAR2(100) NOT NULL, 
    descripcion VARCHAR2(125),
    
    CONSTRAINT PK_MODALIDAD PRIMARY KEY(id),

    UNIQUE(nombre)
);
/


CREATE TABLE JORNADA (
    id NUMBER GENERATED ALWAYS AS IDENTITY,
    nombre VARCHAR2(100) NOT NULL,
    descripcion VARCHAR2(125),

    CONSTRAINT PK_JORNADA PRIMARY KEY(id),
    
    UNIQUE(nombre)
);
/


CREATE TABLE PROGRAMA (
    id NUMBER GENERATED ALWAYS AS IDENTITY, 
    nombre VARCHAR2(100) NOT NULL, 
    otorga_grado VARCHAR2(100) NOT NULL,
    otorga_titulo VARCHAR2(100) NOT NULL, 
    semestre NUMBER(2,0) NOT NULL, 
    
    CONSTRAINT PK_PROGRAMA PRIMARY KEY(id),
    
    UNIQUE(nombre)
);
/


CREATE TABLE PROVINCIA (
    id NUMBER GENERATED ALWAYS AS IDENTITY,
    nombre VARCHAR2(75) NOT NULL,
    id_region NUMBER NOT NULL, 
    
    CONSTRAINT PK_PROVINCIA PRIMARY KEY(id), 
    
    CONSTRAINT FK_PROVINCIA_REGION
        FOREIGN KEY (id_region) REFERENCES REGION(id),
        
    UNIQUE (nombre)
);
/


CREATE TABLE COMUNA (
    id NUMBER GENERATED ALWAYS AS IDENTITY,
    nombre VARCHAR2(75) NOT NULL,
    id_provincia NUMBER NOT NULL,
    
    CONSTRAINT PK_COMUNA PRIMARY KEY(id),
    
    CONSTRAINT FK_COMUNA_PROVINCIA 
        FOREIGN KEY (id_provincia) REFERENCES PROVINCIA(id),
        
    UNIQUE(nombre, id_provincia)
);
/ 


CREATE TABLE DIRECCION (
    id NUMBER GENERATED ALWAYS AS IDENTITY,
    calle VARCHAR2(75) NOT NULL,
    numero VARCHAR2(30) NOT NULL,
    referencias VARCHAR2(200),
    id_comuna NUMBER NOT NULL,
    
    CONSTRAINT PK_DIRECCION PRIMARY KEY(id),
    
    CONSTRAINT FK_DIRECCION_COMUNA
        FOREIGN KEY (id_comuna) REFERENCES COMUNA(id),
    
    UNIQUE (calle, numero, id_comuna)
);
/

-- INSTITUCIÓN (SIN PERSONA AÚN)
CREATE TABLE INSTITUCION (
    id NUMBER GENERATED ALWAYS AS IDENTITY, 
    rut NUMBER(8,0) NOT NULL,
    dv_rut CHAR(1) NOT NULL,
    nombre VARCHAR2(100) NOT NULL,
    id_direccion_legal NUMBER NOT NULL,
    id_representante_legal NUMBER NOT NULL,
    id_maxima_autoridad NUMBER NOT NULL,
    
    CONSTRAINT PK_INSTITUCION PRIMARY KEY(id),
    
    CONSTRAINT FK_INSTITUCION_DIRECCION
        FOREIGN KEY (id_direccion_legal) REFERENCES DIRECCION(id),
/*    
    CONSTRAINT FK_INSTITUCION_PERSONA_REPRESENTANTE
        FOREIGN KEY (id_representante_legal) REFERENCES PERSONA(id),
        
    CONSTRAINT FK_INSTITUCION_PERSONA_AUTORIDAD
        FOREIGN KEY (id_maxima_autoridad) REFERENCES PERSONA(id),
*/       
    UNIQUE(nombre),
    UNIQUE(rut, dv_rut)
);
/


CREATE TABLE PERSONA (
    id NUMBER GENERATED ALWAYS AS IDENTITY, 
    run NUMBER(8,0) NOT NULL,
    dv_run CHAR(1) NOT NULL,
    pnombre VARCHAR2(50) NOT NULL,
    snombre VARCHAR2(50),
    appat VARCHAR2(50) NOT NULL,
    apmat VARCHAR2(50) NOT NULL,
    email VARCHAR2(150) NOT NULL,
    telefono_codigo_pais VARCHAR2(3), -- +56
    telefono_area NUMBER(3), 
    telefono_celular NUMBER(9),
    telefono_fijo NUMBER(8),
    
    CONSTRAINT PK_PERSONA PRIMARY KEY(id),
            
    UNIQUE (run, dv_run)
);
/


CREATE TABLE AREA (
    id NUMBER GENERATED ALWAYS AS IDENTITY, 
    nombre VARCHAR2(75) NOT NULL,
    id_director NUMBER NOT NULL,
    
    CONSTRAINT PK_AREA PRIMARY KEY(id),
    
    CONSTRAINT FK_AREA_DIRECTOR
        FOREIGN KEY(id_director) REFERENCES PERSONA(id),
    
    UNIQUE(nombre)
);
/


CREATE TABLE DOCENTE (
  id_docente NUMBER, 
  carga_semestre NUMBER(3) NOT NULL,
  valor_hora NUMBER(6) NOT NULL,
  id_area NUMBER NOT NULL,
  id_campus NUMBER,
  tipo_contrato VARCHAR2(20) NOT NULL,
  desempenio_annio_anterior NUMBER(2,1),
    
  CONSTRAINT PK_DOCENTE PRIMARY KEY(id_docente),
  
  CONSTRAINT FK_DOCENTE_PERSONA 
    FOREIGN KEY (id_docente) REFERENCES PERSONA(id),

  CONSTRAINT FK_DOCENTE_AREA
    FOREIGN KEY (id_area) REFERENCES AREA(id)
);
/


CREATE TABLE ESTUDIANTE (
    id_estudiante NUMBER,
    
    CONSTRAINT PK_ESTUDIANTE PRIMARY KEY(id_estudiante),
    
    CONSTRAINT fk_estudiante_persona
        FOREIGN KEY (id_estudiante) REFERENCES PERSONA(id)
);
/


CREATE TABLE CAMPUS (
    id NUMBER GENERATED ALWAYS AS IDENTITY,
    nombre VARCHAR2(100) NOT NULL,
    id_direccion NUMBER NOT NULL,
    id_institucion NUMBER NOT NULL,
        
    CONSTRAINT PK_CAMPUS PRIMARY KEY(id),
    
    CONSTRAINT FK_CAMPUS_DIRECCION 
        FOREIGN KEY (id_direccion) REFERENCES DIRECCION(id),
        
    CONSTRAINT FK_CAMPUS_INSTITUCION 
        FOREIGN KEY (id_institucion) REFERENCES INSTITUCION(id)
);
/


CREATE TABLE OFERTA_ACADEMICA (
    id NUMBER GENERATED ALWAYS AS IDENTITY,
    fecha_inicio_vigencia DATE NOT NULL,
    fecha_termino_vigencia DATE NOT NULL,
    fecha_inicio_acreditacion DATE NOT NULL,
    fecha_termino_acreditacion DATE NOT NULL,
    id_programa NUMBER NOT NULL,
    id_jornada NUMBER NOT NULL,
    id_modalidad NUMBER NOT NULL,
    id_campus NUMBER NOT NULL,
        
    CONSTRAINT PK_OFERTA_ACADEMICA PRIMARY KEY(id),
    
    CONSTRAINT FK_OFERTA_ACADEMICA_PROGRAMA 
        FOREIGN KEY (id_programa) REFERENCES PROGRAMA(id),
        
    CONSTRAINT FK_OFERTA_ACADEMICA_JORNADA 
        FOREIGN KEY (id_jornada) REFERENCES JORNADA(id),
        
    CONSTRAINT FK_OFERTA_ACADEMICA_MODALIDAD 
        FOREIGN KEY (id_modalidad) REFERENCES MODALIDAD(id),
        
    CONSTRAINT FK_OFERTA_ACADEMICA_CAMPUS
        FOREIGN KEY (id_campus) REFERENCES CAMPUS(id),
        
    CHECK (fecha_termino_vigencia > fecha_inicio_vigencia),
    CHECK (fecha_termino_acreditacion > fecha_inicio_acreditacion),
    UNIQUE (id_programa, id_jornada, id_modalidad, id_campus)
);
/


CREATE TABLE SOLICITUD_ACREDITACION (
    id NUMBER GENERATED ALWAYS AS IDENTITY, 
    fecha_solicitud DATE NOT NULL, 
    fecha_escritura_publica DATE NOT NULL,
    fecha_entrega_documentacion DATE NOT NULL,
    id_institucion NUMBER NOT NULL,
    id_persona_encargada NUMBER NOT NULL,
    
    CONSTRAINT PK_SOLICITUD_ACREDITACION PRIMARY KEY(id),
    
    CONSTRAINT FK_SOLICITUD_ACREDITACION_PERSONA 
        FOREIGN KEY (id_persona_encargada) REFERENCES PERSONA(id),
    
    CONSTRAINT FK_SOLICITUD_ACREDITACION_INSTITUCION 
        FOREIGN KEY (id_institucion) REFERENCES INSTITUCION(id)
);
/


CREATE TABLE SOLICITUD_OFERTA_ACADEMICA (
    id_oferta_academica NUMBER,
    id_solicitud_acreditacion NUMBER,

    CONSTRAINT PK_SOLICITUD_OFERTA_ACADEMICA PRIMARY KEY (id_oferta_academica, id_solicitud_acreditacion),

    CONSTRAINT FK_SOLICITUD_OFERTA_ACADEMICA_OFERTA_ACADEMICA
        FOREIGN KEY (id_oferta_academica) REFERENCES OFERTA_ACADEMICA(id),
    
    CONSTRAINT FK_SOLICITUD_OFERTA_ACADEMICA_SOLICITUD_ACREDITACION
        FOREIGN KEY (id_solicitud_acreditacion) REFERENCES SOLICITUD_ACREDITACION(id)
);
/


CREATE TABLE DEPENDENCIA (
    id NUMBER GENERATED ALWAYS AS IDENTITY, 
    piso NUMBER(2,0) NOT NULL, 
    numero VARCHAR2(3) DEFAULT 'N/A' NOT NULL,
    metros_cuadrados NUMBER(5,2) NOT NULL,
    capacidad_estudiantes NUMBER(3,0) DEFAULT 0 NOT NULL,
    id_tipo_dependencia NUMBER NOT NULL,
    id_asignacion NUMBER NOT NULL,
    id_campus NUMBER NOT NULL,
    
    CONSTRAINT PK_DEPENDENCIA PRIMARY KEY(id),
    
    CONSTRAINT FK_DEPENDENCIA_TIPO_DEPENDENCIA
        FOREIGN KEY(id_tipo_dependencia) REFERENCES TIPO_DEPENDENCIA(id),
        
    CONSTRAINT FK_DEPENDENCIA_ASIGNACION
        FOREIGN KEY(id_asignacion) REFERENCES ASIGNACION(id),

    CONSTRAINT FK_DEPENDENCIA_CAMPUS
        FOREIGN KEY(id_campus) REFERENCES CAMPUS(id),
    
    UNIQUE(piso, numero, id_campus),
    CHECK(capacidad_estudiantes >= 0)
);
/


CREATE TABLE DEPENDENCIA_EQUIPAMIENTO(
    id_equipamiento NUMBER NOT NULL,
    id_dependencia NUMBER NOT NULL,
    cantidad NUMBER(3,0) NOT NULL,

    CONSTRAINT PK_DEPENDENCIA_EQUIPAMIENTO PRIMARY KEY (id_equipamiento, id_dependencia),

    CONSTRAINT FK_DEPENDENCIA_EQUIPAMIENTO_EQUIPAMIENTO
        FOREIGN KEY (id_equipamiento) REFERENCES EQUIPAMIENTO(id),
        
    CONSTRAINT FK_DEPENDENCIA_EQUIPAMIENTO_DEPENDENCIA
        FOREIGN KEY(id_dependencia) REFERENCES DEPENDENCIA(id),
        
    CHECK(cantidad >= 0)
);
/


CREATE TABLE DESEMPENNO_ACADEMICO (
    id NUMBER GENERATED ALWAYS AS IDENTITY, 
    ec_ptos NUMBER(2,1) NOT NULL, 
    aa_ptos NUMBER(2,1) NOT NULL, 
    ee_ptos NUMBER(2,1) NOT NULL, 
    ta_ptos NUMBER(2,1) NOT NULL,
    gd_ptos NUMBER(2,1) NOT NULL,
    observaciones VARCHAR2(150),
    id_docente NUMBER NOT NULL,
    
    CONSTRAINT PK_DESEMPENNO_ACADEMICO PRIMARY KEY(id),
    
    CONSTRAINT FK_DESEMPENNO_ACADEMICO_DOCENTE
        FOREIGN KEY (id_docente) REFERENCES DOCENTE(id_docente),

    CHECK (ec_ptos BETWEEN 1 AND 5),
    CHECK (aa_ptos BETWEEN 1 AND 5),
    CHECK (ee_ptos BETWEEN 1 AND 5),
    CHECK (ta_ptos BETWEEN 1 AND 5),
    CHECK (gd_ptos BETWEEN 1 AND 5)
);
/


--============================================================================--
/*---- CREACIÓN DE RELACIONES FK FALTANTES ----*/
--============================================================================--
ALTER TABLE INSTITUCION 
ADD CONSTRAINT FK_INSTITUCION_PERSONA_REPRESENTANTE
FOREIGN KEY (id_representante_legal) REFERENCES PERSONA(id);

ALTER TABLE INSTITUCION 
ADD CONSTRAINT FK_INSTITUCION_PERSONA_AUTORIDAD
FOREIGN KEY (id_maxima_autoridad) REFERENCES PERSONA(id);

ALTER TABLE DOCENTE 
MODIFY id_campus NOT NULL;

ALTER TABLE DOCENTE
ADD CONSTRAINT FK_DOCENTE_CAMPUS
FOREIGN KEY (id_campus) REFERENCES CAMPUS(id);


--============================================================================--
/*---- INSERCION DE DATOS AL MODELO ----*/
--============================================================================--
-- REGIONES
--============================================================================--
INSERT INTO REGION (nombre)
    VALUES ('COQUIMBO');

INSERT INTO REGION (nombre) 
    VALUES ('VALPARAÍSO');

INSERT INTO REGION (nombre) 
    VALUES ('MAULE');

INSERT INTO REGION (nombre) 
    VALUES ('ANTOFAGASTA');

INSERT INTO REGION (nombre) 
    VALUES ('MAGALLANES Y DE LA ANTÁRTICA');

INSERT INTO REGION (nombre) 
    VALUES ('TARAPACÁ');

INSERT INTO REGION (nombre) 
    VALUES ('LA ARAUCANÍA');

INSERT INTO REGION (nombre) 
    VALUES ('ÑUBLE');

INSERT INTO REGION (nombre) 
    VALUES ('LOS LAGOS');

INSERT INTO REGION (nombre) 
    VALUES ('LOS RÍOS');


--============================================================================--
-- PROVINCIAS
--============================================================================--
INSERT INTO PROVINCIA (nombre, id_region) 
    VALUES ('ELQUI', 1);
    
INSERT INTO PROVINCIA (nombre, id_region) 
    VALUES ('MARGA MARGA', 2);
    
INSERT INTO PROVINCIA (nombre, id_region) 
    VALUES ('LINARES', 3);
    
INSERT INTO PROVINCIA (nombre, id_region) 
    VALUES ('CAUQUENES', 3);
    
INSERT INTO PROVINCIA (nombre, id_region) 
    VALUES ('ANTOFAGASTA', 4);
    
INSERT INTO PROVINCIA (nombre, id_region) 
    VALUES ('TIERRA DEL FUEGO', 5);
    
INSERT INTO PROVINCIA (nombre, id_region) 
    VALUES ('TALCA', 3);
    
INSERT INTO PROVINCIA (nombre, id_region) 
    VALUES ('IQUIQUE', 6);
    
INSERT INTO PROVINCIA (nombre, id_region) 
    VALUES ('CAUTÍN', 7);
    
INSERT INTO PROVINCIA (nombre, id_region) 
    VALUES ('VALPARAÍSO', 2);
    
INSERT INTO PROVINCIA (nombre, id_region) 
    VALUES ('DIGUILLÍN', 8);
    
INSERT INTO PROVINCIA (nombre, id_region) 
    VALUES ('LLANQUIHUE', 9);
    
INSERT INTO PROVINCIA (nombre, id_region) 
    VALUES ('QUILLOTA', 2);
    
INSERT INTO PROVINCIA (nombre, id_region) 
    VALUES ('RANCO', 10);



--============================================================================--
-- COMUNAS
--============================================================================--
INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('LA SERENA', 1);

INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('QUILPUÉ', 2);

INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('LINARES', 3);

INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('CAUQUENES', 4);

INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('ANTOFAGASTA', 5);

INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('PORVENIR', 6);

INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('TALCA', 7);

INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('IQUIQUE', 8);

INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('VILLARRICA', 9);

INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('VICUÑA', 1);

INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('PUCÓN', 9);

INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('VALPARAÍSO', 10);

INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('CHILLÁN', 11);

INSERT INTO COMUNA (nombre, id_provincia)

    VALUES ('COQUIMBO', 1);
INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('PUERTO MONTT', 12);

INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('LA CALERA', 13);

INSERT INTO COMUNA (nombre, id_provincia) 
    VALUES ('RÍO BUENO', 14);


--============================================================================--
-- DIRECCIONES LEGALES
--============================================================================--
INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('AV. INSTITUTO 1', '100', 1);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('AV. INSTITUTO 2', '200', 2);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('CALLE FUTURO', '300', 3);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('CALLE AVANCE', '400', 4);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('CALLE CREAR', '500', 5);



--===============================================--
-- DIRECCIONES CAMPUS DUOC UC
--===============================================--
INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('LOS ALMENDROS', '234', 1);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('LOS CACTUS', '890', 2);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('LOS RÍOS', '78990', 3);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('LOS PUNTES', '789', 4);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('CAMINO A SAN PEDRO', '234', 5);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('LOS HIELOS', '456', 6);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('LOS QUILLAYES', '234', 7);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('DEL MAR', '789', 8);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('LOS RIOS', '890', 9);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('CAMINO A LOS MONTES', '567', 10);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('CAMINO A LOS VOLCANES', '567', 11);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('LOS OLIVOS', '123', 12);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('LOS PUMAS', '890', 13);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('LOS LAURELES', '456', 14);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('LOS GIRASOLES', '456', 15);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('LOS PATOS', '456', 16);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('CAMINO A LOS VOLCANES', '567', 15);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('LOS CERROS', '234', 17);

INSERT INTO DIRECCION (calle, numero, id_comuna) 
    VALUES ('LOS FIORDOS', '234', 15);


--============================================================================--
-- DIRECCIÓN CAMPUS BULNES
--============================================================================--
INSERT INTO DIRECCION (calle, numero, id_comuna)
    VALUES ('AV. BULNES', '1234', 3);


--============================================================================--
-- INSERT PERSONA REPRESENTANTE LEGAL Y MAXIMA AUTORIDAD 
--============================================================================--
-- INSTITUCION 1
INSERT INTO PERSONA(run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo)
    VALUES(16823456, 'K', 'Carlos', 'Andrés', 'Muñoz', 'Rojas', 'carlos.munoz@inst1.cl', '+56', 2, 2345678, 22220001);

INSERT INTO PERSONA(run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo)
    VALUES(15432987, '3', 'Patricia', 'Alejandra', 'Riquelme', 'Navarro', 'patricia.riquelme@inst1.cl', '+56', 2, 3456789, 22220002);

-- INSTITUCION 2
INSERT INTO PERSONA(run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo) 
    VALUES (17234567, '5', 'María', 'Elena', 'González', 'Pérez','maria.gonzalez@inst2.cl', '+56', 41, 4567890, 33330001);

INSERT INTO PERSONA(run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo)
    VALUES(18945678, '2', 'Ricardo', NULL, 'Araya', 'Silva','ricardo.araya@inst2.cl', '+56', 41, 5678901, 33330002);

-- INSTITUCION 3
INSERT INTO PERSONA(run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo)
    VALUES(13123456, '7', 'Jorge', NULL, 'Soto', 'Fernández','jorge.soto@inst3.cl', '+56', 32, 6789012, 44440001);

INSERT INTO PERSONA(run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo)
    VALUES(17876543, '9', 'Claudia', 'Isabel', 'Herrera', 'Torres','claudia.herrera@inst3.cl', '+56', 32, 7890123, 44440002);

-- INSTITUCION 4
INSERT INTO PERSONA(run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo)
    VALUES(17654321, '4', 'Ana', 'Beatriz', 'Vargas', 'López','ana.vargas@inst4.cl', '+56', 72, 8901234, 55550001);

INSERT INTO PERSONA(run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo)
    VALUES(16543210, '6', 'Fernando', 'José', 'Paredes', 'Contreras','fernando.paredes@inst4.cl', '+56', 72, 9012345, 55550002);

-- INSTITUCION 5
INSERT INTO PERSONA(run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo)
    VALUES(18765432, '1', 'Luis', 'Fernando', 'Castro', 'Morales','luis.castro@inst5.cl', '+56', 2, 1234567, 66660001);

INSERT INTO PERSONA(run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo)
    VALUES (17432109, '8', 'Daniela', NULL, 'Sepúlveda', 'Fuentes','daniela.sepulveda@inst5.cl', '+56', 2, 2345671, 66660002);


--============================================================================--
-- INSERT DIRECTORES
--============================================================================--
INSERT INTO PERSONA(run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo)
    VALUES(17654321, '9', 'Fernando', 'Andrés', 'Cabrera', 'Rojas','fcabrera@institucion.cl', '+56', 2, 2345678, 22221111);

INSERT INTO PERSONA(run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo)
    VALUES(18234567, '4', 'Sergio', NULL, 'Guerra', 'Pérez','sguerra@institucion.cl', '+56', 41, 3456789, 22222222);

INSERT INTO PERSONA (run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo)
    VALUES(16987654, '2', 'Rodrigo', 'Esteban', 'Araya', 'Muñoz','raraya@institucion.cl', '+56', 32, 4567890, 22223333);

INSERT INTO PERSONA (run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo)
    VALUES(15876543, '7', 'Claudia', 'Beatriz', 'Olmedo', 'Silva','colmedo@institucion.cl', '+56', 72, 5678901, 22224444);

INSERT INTO PERSONA(run,
                    dv_run,
                    pnombre,
                    snombre,
                    appat,
                    apmat,
                    email,
                    telefono_codigo_pais,
                    telefono_area,
                    telefono_celular,
                    telefono_fijo)
    VALUES(18765431, '1', 'Marcelo', NULL, 'Bulnes', 'Contreras','mbulnes@institucion.cl', '+56', 2, 6789012, 22225555);


--============================================================================--
-- INSERT INSTITUCIONES
--============================================================================--
INSERT INTO INSTITUCION (rut, 
                        dv_rut,
                        nombre, 
                        id_direccion_legal,
                        id_representante_legal, 
                        id_maxima_autoridad)
    VALUES (11111111, 'K', 'DUOC UC', 1, 1, 2);

INSERT INTO INSTITUCION (rut,
                         dv_rut,
                         nombre,
                         id_direccion_legal,
                         id_representante_legal,
                         id_maxima_autoridad)
    VALUES (22222222, '1', 'INACAP', 2, 3, 4);

INSERT INTO INSTITUCION (rut,
                         dv_rut,
                         nombre,
                         id_direccion_legal,
                         id_representante_legal,
                         id_maxima_autoridad)
    VALUES (33333333, '2', 'INSTITUTO FUTURO', 3, 5, 6);

INSERT INTO INSTITUCION (rut,
                         dv_rut,
                         nombre,
                         id_direccion_legal,
                         id_representante_legal,
                         id_maxima_autoridad)
    VALUES (44444444, '3', 'INSTITUTO AVANCE', 4, 7, 8);

INSERT INTO INSTITUCION (rut,
                         dv_rut,
                         nombre,
                         id_direccion_legal,
                         id_representante_legal,
                         id_maxima_autoridad)
    VALUES (55555555, '4', 'INSTITUTO CREAR', 5, 9, 10);


--============================================================================--
-- INSERT AREA
--============================================================================--
INSERT INTO AREA (nombre, id_director)
    VALUES('ELECTRICIDAD', 11);

INSERT INTO AREA (nombre, id_director)
    VALUES('SALUD', 12);

INSERT INTO AREA (nombre, id_director)
    VALUES('QUÍMICA', 13);

INSERT INTO AREA (nombre, id_director)
    VALUES('DISEÑO', 14);

INSERT INTO AREA (nombre, id_director)
    VALUES('TELECOMUNICACIONES', 15);


--============================================================================--
--INSERTANDO CAMPUS
--============================================================================--
INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('ARTURO PRATT', 6, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion)  
	VALUES('CAMPUS CACTUS DEL VALLE', 7, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('CAMPUS RÍO CLARO', 8, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('CAMPUS PUNTES DEL MAULE', 9, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('CAMPUS SAN PEDRO ALTO', 10, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('CAMPUS HIELOS PATAGÓNICOS', 11,1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion)
	VALUES('CAMPUS QUILLAYES DEL MAULE', 12,1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('CAMPUS MAR PACÍFICO ', 13,1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('CAMPUS RÍOS DEL SUR', 14,1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion)  
	VALUES('CAMPUS MONTES DE VICUÑA', 15, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('CAMPUS VOLCANES DE PUCÓN', 16, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('CAMPUS OLIVOS DEL PUERTO', 17, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('CAMPUS PUMAS DEL ÑUBLE', 18, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('CAMPUS LAURELES DE LA BAHÍA', 19, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('CAMPUS GIRASOLES DEL SUR ', 20, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('CAMPUS PATOS DEL VALLE', 21, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('CAMPUS VOLCANES DEL LAGO', 22, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion)  
	VALUES('CAMPUS CERROS VERDES ', 23, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('CAMPUS FIORDOS AUSTRAL', 24, 1);

INSERT INTO CAMPUS(nombre,
                   id_direccion,
                   id_institucion) 
	VALUES('BULNES', 25, 2);
    
--=======================-- 
-- TIPOS DE DEPENDENCIA 
--=======================-- 
INSERT INTO TIPO_DEPENDENCIA(nombre)
	VALUES ('SALA');

INSERT INTO TIPO_DEPENDENCIA(nombre)
	VALUES ('TALLER');

INSERT INTO TIPO_DEPENDENCIA(nombre)
	VALUES ('VIVERO EDUCATIVO');

INSERT INTO TIPO_DEPENDENCIA(nombre)
	VALUES ('COMPUTACIÓN');

INSERT INTO TIPO_DEPENDENCIA(nombre)
	VALUES ('LABORATORIO');

INSERT INTO TIPO_DEPENDENCIA(nombre)
	VALUES ('CUBÍCULO');

INSERT INTO TIPO_DEPENDENCIA(nombre)
    VALUES ('BOX');


--====================================================--
-- INSERT ASIGNACIONES
--====================================================--
INSERT INTO ASIGNACION(nombre)
	VALUES ('TRANSVERSAL');

INSERT INTO ASIGNACION(nombre)
	VALUES ('MECÁNICA');

INSERT INTO ASIGNACION(nombre)
	VALUES ('INFORMÁTICA');

INSERT INTO ASIGNACION(nombre)
	VALUES ('DISEÑO');

INSERT INTO ASIGNACION(nombre)
	VALUES ('SALUD');

INSERT INTO ASIGNACION(nombre)
	VALUES ('TELECOMUNICACIONES');

INSERT INTO ASIGNACION(nombre)
	VALUES ('AGRÍCOLA');

INSERT INTO ASIGNACION(nombre)
	VALUES ('QUÍMICA');

INSERT INTO ASIGNACION(nombre)
	VALUES ('BIBLIOTECA');

INSERT INTO ASIGNACION(nombre)
	VALUES ('ELECTRICIDAD');


--=======================--  
-- INSERT EQUIPAMIENTO
--=======================-- 
INSERT INTO EQUIPAMIENTO(nombre)
	VALUES ('MESA');

INSERT INTO EQUIPAMIENTO(nombre)
	VALUES ('PC');

INSERT INTO EQUIPAMIENTO(nombre)
	VALUES ('MESON');

INSERT INTO EQUIPAMIENTO(nombre)
	VALUES ('PANEL');

INSERT INTO EQUIPAMIENTO(nombre)
	VALUES ('CAMA');


--=======================================--    
-- DEPENDENCIAS CAMPUS INSTITUCION DUOC UC
--=======================================--    
INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus) 
    VALUES (1, 'A01', 72.68, 32, 1, 1, 6);
    
INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A02', 70.68, 32, 1, 1, 6);
    
INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A03', 60.18, 32, 1, 1, 6);
    
INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A04', 53.96, 30, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A05', 87.56, 40, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A06', 77.56, 40, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A07', 83.06, 40, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A08', 75.56, 40, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A09', 64.46, 30, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A10', 50.96, 30, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A11', 57.96, 30, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A12', 69.17, 35, 2, 10, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A13', 78.81, 35, 2, 10, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A14', 58.92, 35, 2, 10, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A15', 27.39, 35, 2, 2, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A16', 27.06, 35, 2, 2, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A17', 99.09, 35, 2, 3, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A18', 84.49, 35, 2, 4, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A19', 44.08, 35, 2, 5, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A20', 27.96, 35, 2, 5, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'A21', 130.42, 35, 2, 6, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'V01', 7.93, 45, 3, 7, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'V02', 12.26, 45, 3, 7, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (1, 'V03', 9.26, 45, 3, 7, 6);
    
INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B01', 54.96, 30, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B02', 62.46, 30, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B03', 56.46, 30, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B04', 78.56, 40, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B05', 81.89, 40, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus) 
    VALUES (2, 'B06', 88.56, 40, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B07', 77.56, 40, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B08', 80.56, 40, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B09', 77.06, 40, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B10', 79.56, 40, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B11', 78.56, 40, 1, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B12', 66.30, 30, 4, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B13', 68.97, 30, 4, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B14', 71.63, 30, 4, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B15', 70.97, 30, 4, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B16', 67.30, 30, 4, 1, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B17', 59.47, 25, 4, 4, 6);

INSERT INTO DEPENDENCIA(piso, 
                        numero,
                        metros_cuadrados,
                        capacidad_estudiantes,
                        id_tipo_dependencia,
                        id_asignacion,
                        id_campus)
    VALUES (2, 'B18', 56.47, 25, 4, 3, 6);
       
INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(3, 'C01', 78.56, 40, 1, 1, 6);
    
INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(3, 'C02', 82.56, 40, 1, 1, 6);
      
INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(3, 'C03', 80.06, 40, 1, 1, 6);
    
INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(3, 'C04', 83.56, 40, 1, 1, 6);

INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(3, 'C05', 70.26, 35, 1, 1, 6);

INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(3, 'C06', 68.26, 35, 1, 1, 6);

INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(3, 'C07', 66.26, 35, 1, 1, 6);

INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(3, 'C08', 70.59, 35, 1, 1, 6);

INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(3, 'C09', 61.26, 35, 1, 1, 6);
    
INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(3, 'C10', 51.17, 25, 5, 8, 6);

INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(3, 'C11', 52.84, 25, 5, 8, 6);

INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(3, 'C12', 55.84, 25, 5, 8, 6);

INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(3, 'C13', 32.02, 35, 5, 7, 6);
    
INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(3, 'C14', 37.94, 35, 5, 2, 6);
    
INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(4, 'D05', 9.63, 5, 6, 9, 6);

INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(4, 'D06', 11.63, 5, 6, 9, 6);

INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(4, 'D07', 9.13, 3, 6, 9, 6);

INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(4, 'D08', 8.63, 3, 6, 9, 6);

INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(4, 'D09', 3.63, 5, 6, 9, 6);

INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(4, 'D10', 8.63, 5, 6, 9, 6);       

INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(4, 'D01', 23.09, 35, 1, 4, 20);
    
INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(4, 'D02', 25.09, 35, 1, 4, 20);
    
INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(4, 'D03', 55.51, 30, 1, 10, 20);
    
INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(4, 'D04', 54.10, 30, 1, 10, 20);
    
INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(4, 'D11', 17.04, 7, 7, 5, 20);
    
INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(4, 'D12', 13.91, 7, 7, 5, 20);
    
INSERT INTO DEPENDENCIA (piso,
                         numero,
                         metros_cuadrados,
                         capacidad_estudiantes,
                         id_tipo_dependencia,
                         id_asignacion,
                         id_campus) 
    VALUES(4, 'D13', 19.24, 10, 7, 5, 20);  



--============================================================================--
-- INSERT DEPENDENCIA_EQUIPAMIENTO
--============================================================================--
-- DEPENDENCIA 1
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,1,33);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,1,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,1,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,1,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,1,0);

-- DEPENDENCIA 2
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,2,33);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,2,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,2,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,2,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,2,0);

-- DEPENDENCIA 3
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,3,33);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,3,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,3,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,3,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,3,0);

-- DEPENDENCIA 4
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,4,31);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,4,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,4,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,4,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,4,0);

-- DEPENDENCIA 5
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,5,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,5,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,5,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,5,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,5,0);

-- DEPENDENCIA 6
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,6,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,6,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,6,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,6,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,6,0);

-- DEPENDENCIA 7
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,7,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,7,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,7,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,7,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,7,0);

-- DEPENDENCIA 8
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,8,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,8,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,8,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,8,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,8,0);

-- DEPENDENCIA 9
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,9,31);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,9,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,9,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,9,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,9,0);

-- DEPENDENCIA 10
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,10,31);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,10,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,10,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,10,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,10,0);

-- DEPENDENCIA 11
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,11,31);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,11,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,11,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,11,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,11,0);

-- DEPENDENCIA 12 
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,12,12);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,12,3);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,12,6);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,12,2);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,12,0);

-- DEPENDENCIA 13
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,13,14);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,13,3);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,13,6);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,13,3);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,13,0);

-- DEPENDENCIA 14
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,14,12);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,14,3);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,14,6);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,14,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,14,0);

-- DEPENDENCIA 15
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,15,3);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,15,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,15,2);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,15,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,15,0);

-- DEPENDENCIA 16
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,16,3);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,16,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,16,2);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,16,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,16,0);

-- DEPENDENCIA 17 
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,17,36);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,17,10);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,17,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,17,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,17,0);

-- DEPENDENCIA 18
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,18,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,18,12);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,18,12);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,18,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,18,0);

-- DEPENDENCIA 19
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,19,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,19,3);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,19,4);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,19,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,19,2);

-- DEPENDENCIA 20
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,20,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,20,3);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,20,4);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,20,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,20,1);

-- DEPENDENCIA 21
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,21,36);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,21,5);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,21,8);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,21,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,21,0);

-- DEPENDENCIA 22
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,22,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,22,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,22,2);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,22,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,22,0);

-- DEPENDENCIA 23
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,23,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,23,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,23,2);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,23,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,23,0);

-- DEPENDENCIA 24
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,24,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,24,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,24,2);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,24,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,24,0);

-- DEPENDENCIA 25
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,25,31);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,25,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,25,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,25,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,25,0);

-- DEPENDENCIA 26
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,26,31);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,26,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,26,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,26,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,26,0);

-- DEPENDENCIA 27
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,27,31);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,27,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,27,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,27,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,27,0);

-- DEPENDENCIA 28
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,28,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,28,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,28,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,28,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,28,0);

-- DEPENDENCIA 29
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,29,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,29,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,29,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,29,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,29,0);

-- DEPENDENCIA 30
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,30,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,30,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,30,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,30,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,30,0);

-- DEPENDENCIA 31
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,31,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,31,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,31,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,31,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,31,0);

-- DEPENDENCIA 32
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,32,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,32,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,32,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,32,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,32,0);

-- DEPENDENCIA 33
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,33,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,33,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,33,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,33,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,33,0);

-- DEPENDENCIA 34
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,34,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,34,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,34,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,34,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,34,0);

-- DEPENDENCIA 35
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,35,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,35,31);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,35,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,35,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,35,0);

-- DEPENDENCIA 36
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,36,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,36,31);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,36,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,36,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,36,0);

-- DEPENDENCIA 37
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,37,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,37,31);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,37,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,37,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,37,0);

-- DEPENDENCIA 38
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,38,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,38,31);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,38,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,38,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,38,0);

-- DEPENDENCIA 39
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,39,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,39,31);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,39,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,39,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,39,0);

-- DEPENDENCIA 40
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,40,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,40,31);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,40,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,40,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,40,0);

-- DEPENDENCIA 41 
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,41,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,41,26);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,41,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,41,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,41,0);

-- DEPENDENCIA 42 
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,42,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,42,26);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,42,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,42,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,42,0);

-- DEPENDENCIA 43
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,43,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,43,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,43,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,43,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,43,0);

-- DEPENDENCIA 44
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,44,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,44,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,44,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,44,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,44,0);

-- DEPENDENCIA 45
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,45,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,45,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,45,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,45,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,45,0);

-- DEPENDENCIA 46
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,46,41);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,46,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,46,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,46,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,46,0);

-- DEPENDENCIA 47
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,47,36);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,47,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,47,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,47,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,47,0);

-- DEPENDENCIA 48
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,48,36);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,48,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,48,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,48,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,48,0);

-- DEPENDENCIA 49
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,49,36);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,49,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,49,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,49,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,49,0);

-- DEPENDENCIA 50
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,50,36);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,50,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,50,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,50,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,50,0);

-- DEPENDENCIA 51
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,51,36);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,51,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,51,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,51,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,51,0);

-- DEPENDENCIA 52 
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,52,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,52,6);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,52,8);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,52,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,52,0);

-- DEPENDENCIA 53
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,53,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,53,6);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,53,8);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,53,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,53,0);

-- DEPENDENCIA 54
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,54,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,54,6);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,54,8);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,54,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,54,0);

-- DEPENDENCIA 55
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,55,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,55,5);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,55,4);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,55,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,55,0);

-- DEPENDENCIA 56 
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,56,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,56,5);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,56,4);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,56,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,56,0);

-- DEPENDENCIA 57
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,57,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,57,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,57,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,57,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,57,0);

-- DEPENDENCIA 58
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,58,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,58,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,58,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,58,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,58,0);

-- DEPENDENCIA 59
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,59,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,59,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,59,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,59,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,59,0);

-- DEPENDENCIA 60
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,60,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,60,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,60,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,60,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,60,0);

-- DEPENDENCIA 61 
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,61,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,61,4);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,61,3);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,61,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,61,0);

-- DEPENDENCIA 62
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,62,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,62,4);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,62,3);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,62,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,62,0);

-- DEPENDENCIA 63 
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,63,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,63,2);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,63,5);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,63,3);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,63,0);

-- DEPENDENCIA 64
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,64,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,64,2);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,64,5);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,64,4);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,64,0);

-- DEPENDENCIA 65 
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,65,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,65,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,65,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,65,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,65,2);

-- DEPENDENCIA 66
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (1,66,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (2,66,1);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (3,66,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (4,66,0);
INSERT INTO DEPENDENCIA_EQUIPAMIENTO VALUES (5,66,3);



--============================================================================--
-- INSERT DOCENTES
--============================================================================--
--PERSONAS
INSERT INTO PERSONA 
    VALUES (DEFAULT,11140787,'8','BRYON','NELSON','ACEVEDO','ARROYO','bryon.acevedo@mail.cl','+56','3',52036103,85337363);

INSERT INTO PERSONA 
    VALUES (DEFAULT,8387183,'2','KOLDO','RANDY','ALTAMIRANO','SOTO','koldo.altamirano@mail.cl','+56','3',79492956,19099464);

INSERT INTO PERSONA 
    VALUES (DEFAULT,10059014,'5','RACHAEL','ROMINA','AMAYA','ACEVEDO','rachael.amaya@mail.cl','+56','3',87947734,16254989);

INSERT INTO PERSONA 
    VALUES (DEFAULT,8682212,'5','MARLENE','GIANNINA','BAQUEDANO','VILLEGAS','marlene.baquedano@mail.cl','+56','3',963024044,94453414);

INSERT INTO PERSONA 
    VALUES (DEFAULT,10550729,'2','ANTONIA','GUADALUPE','BAQUEDANO','ZURITA','antonia.baquedano@mail.cl','+56','4',799003817,41673063);

INSERT INTO PERSONA 
    VALUES (DEFAULT,9272270,'K','THELMA','CARMEN','BEAN','CUNNINGHAM','thelma.bean@mail.cl','+56','3',817663364,76829927);

INSERT INTO PERSONA 
    VALUES (DEFAULT,13402676,'2','RAUL','SERGIO','BEAN','MANDIOLA','raul.bean@mail.cl','+56','4',953718926,50272404);

INSERT INTO PERSONA 
    VALUES (DEFAULT,13894391,'7','MARIANA','KISHA','BELTRAN','CORTES','mariana.beltran@mail.cl','+56','2',794654088,39316685);

INSERT INTO PERSONA 
    VALUES (DEFAULT,9075584,'5','WENCESLAO','ARTURO','BENITEZ','BRIGGS','wenceslao.benitez@mail.cl','+56','3',721722590,84967671);

INSERT INTO PERSONA 
    VALUES (DEFAULT,11435816,'K','JOEL','SIMON','BERRIOS','VENEGAS','joel.berrios@mail.cl','+56','2',864972837,52062040);

INSERT INTO PERSONA 
    VALUES (DEFAULT,8190497,'K','VICENTE','MAURICIO','BETANZO','OJEDA','vicente.betanzo@mail.cl','+56','3',958752190,39834484);

INSERT INTO PERSONA 
    VALUES (DEFAULT,13599362,'3','WENCESLAO','VENANCIO','BRAVO','OGAZ','wenceslao.bravo@mail.cl','+56','2',995566580,11394650);

INSERT INTO PERSONA 
    VALUES (DEFAULT,8485526,'6','GLORIA','PROSPERINA','BURGOS','CUNNINGHAM','gloria.burgos@mail.cl','+56','4',937818032,13757702);

INSERT INTO PERSONA 
    VALUES (DEFAULT,8288840,'7','ANTONIA','CARLOTA','BURGOS','ESCALONA','antonia.burgos@mail.cl','+56','2',815336242,79365723);

INSERT INTO PERSONA 
    VALUES (DEFAULT,10944101,'1','ELBA','GRACIELA','BUSTOS','ORELLANA','elba.bustos@mail.cl','+56','2',728078321,99728786);

INSERT INTO PERSONA 
    VALUES (DEFAULT,12320903,'8','FRANCISCA','GUADALUPE','CABEZAS','ECHEVERRIA','francisca.cabezas@mail.cl','+56','2',745023165,62076956);

INSERT INTO PERSONA 
    VALUES (DEFAULT,10255700,'2','WANDA','INES','CHAMBLAS','MOLINA','wanda.chamblas@mail.cl','+56','3',824915881,41732633);

INSERT INTO PERSONA 
    VALUES (DEFAULT,14976164,'8','JULIA','ELBA','CID','BADILLA','julia.cid@mail.cl','+56','4',857489190,69044593);

INSERT INTO PERSONA 
    VALUES (DEFAULT,12222560,'K','EUGENIA','JOVITA','CORDOVA','CHACON','eugenia.cordova@mail.cl','+56','3',795948161,91855628);

--============================================================================--
--DE PERSONAS A DOCENTES
--============================================================================--
INSERT INTO DOCENTE VALUES (16, 72, 12252, 1, 6, 'PLANTA', 3.6);
INSERT INTO DOCENTE VALUES (17, 180, 11394, 2, 7, 'PLANTA', 4.0);
INSERT INTO DOCENTE VALUES (18, 360, 13168, 2, 8, 'PLANTA', 2.3);
INSERT INTO DOCENTE VALUES (19, 828, 12788, 3, 9, 'PLANTA', 3.5);
INSERT INTO DOCENTE VALUES (20, 216, 15079, 2, 10, 'PLANTA', 2.8);
INSERT INTO DOCENTE VALUES (21, 486, 12888, 3, 11, 'PLANTA', 2.6);
INSERT INTO DOCENTE VALUES (22, 144, 13881, 2, 12, 'PLANTA', 3.9);
INSERT INTO DOCENTE VALUES (23, 234, 11746, 4, 13, 'PLANTA', 3.4);
INSERT INTO DOCENTE VALUES (24, 810, 14155, 1, 14, 'PLANTA', 2.1);
INSERT INTO DOCENTE VALUES (25, 792, 10453, 5, 15, 'PLANTA', 1.8);
INSERT INTO DOCENTE VALUES (26, 540, 14118, 1, 16, 'PLANTA', 3.0);
INSERT INTO DOCENTE VALUES (27, 288, 12219, 2, 17, 'PLANTA', 3.8);
INSERT INTO DOCENTE VALUES (28, 936, 12108, 4, 18, 'PLANTA', 2.9);
INSERT INTO DOCENTE VALUES (29, 667, 10779, 1, 19, 'PLANTA', 2.4);
INSERT INTO DOCENTE VALUES (30, 468, 9691, 2, 18, 'PLANTA', 1.5);
INSERT INTO DOCENTE VALUES (31, 288, 11992, 4, 17, 'PLANTA', 3.3);
INSERT INTO DOCENTE VALUES (32, 144, 15657, 3, 16, 'PLANTA', 2.6);
INSERT INTO DOCENTE VALUES (33, 234, 14004, 1, 15, 'PLANTA', 3.7);
INSERT INTO DOCENTE VALUES (34, 162, 10547, 5, 14, 'PLANTA', 4.0);

--============================================================================--
-- DESEMPEÑO ACADEMICO
--============================================================================--
INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (3,1,3,1,3,NULL,16);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente)  
    VALUES (2,3,4,5,1,NULL,17);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (2,4,1,5,5,NULL,18);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (4,4,5,5,2,NULL,19);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (1,2,4,1,5,NULL,20);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (2,4,2,1,1,NULL,21);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (4,3,3,5,5,NULL,22);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (5,1,1,2,1,NULL,23);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (1,2,1,2,4,NULL,24);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente)  
    VALUES (4,2,2,4,5,NULL,25);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (4,4,3,2,4,NULL,26);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (5,2,4,4,3,NULL,27);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (5,4,3,3,5,NULL,28);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (3,5,3,5,4,NULL,29);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (5,5,5,2,1,NULL,30);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (3,1,3,2,5,NULL,31);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente) 
    VALUES (2,5,5,3,2,NULL,32);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente)  
    VALUES (2,2,4,4,3,NULL,33);

INSERT INTO DESEMPENNO_ACADEMICO(ec_ptos,
                                 aa_ptos,
                                 ee_ptos,
                                 ta_ptos,
                                 gd_ptos,
                                 observaciones,
                                 id_docente)  
    VALUES (3,3,4,3,4,NULL,34);


COMMIT;


--============================================================================--
-- VISTA COMO EN EL WORD
--============================================================================--
SELECT 
    INITCAP(i.nombre) 
        AS "INSTITUCIÓN",
    INITCAP(c.nombre) 
        AS "CAMPUS",

    p.run || '-' || p.dv_run 
        AS "Rut",

    INITCAP(p.pnombre || ' ' || 
    p.snombre || ' ' || 
    p.appat || ' ' || 
    p.apmat) 
        AS "Docente",
        
    p.telefono_codigo_pais || ' ' || 
    p.telefono_area || ' ' || 
    SUBSTR(TO_CHAR(p.telefono_fijo), 1, 4) || ' ' || 
    SUBSTR(TO_CHAR(p.telefono_fijo), 5, 4) 
        AS "Telefono fijo",
        
    p.telefono_codigo_pais || ' ' || 
    SUBSTR(TO_CHAR(p.telefono_celular), 1, 4) || ' ' || 
    SUBSTR(TO_CHAR(p.telefono_celular), 5, 4) 
        AS "Telefono celular",
        
    INITCAP(dir.calle || ' ' || 
    dir.numero || ', ' || 
    com.nombre || ', ' || 
    prov.nombre || ', ' || 
    r.nombre) 
        AS "DIRECCIÓN",

    UPPER(SUBSTR(pd.pnombre,1,1)) || '.' || INITCAP(pd.appat) 
        AS "Director",
        
    INITCAP(a.nombre) 
        AS "Área",

    d.carga_semestre 
        AS "Carga Acad",
    
    d.valor_hora 
        AS "Valor Hora",
    
    (d.carga_semestre * d.valor_hora) 
        AS "Salario",

    'El último desempeño docente fue ' || '' || d.desempenio_annio_anterior AS "Desempeño Anterior",

    da.ec_ptos AS "EC_Ptos",
    da.ec_ptos * 0.10 AS "Pond_EC",
    da.aa_ptos AS "AA_Ptos",
    da.aa_ptos * 0.10  AS "Pond_AA",
    da.ee_ptos AS "EE_Ptos",
    da.ee_ptos * 0.35 AS "Pond_EE",
    da.ta_ptos AS "TA_Ptos",
    da.ta_ptos * 0.20 AS "Pond_TA",    
    da.gd_ptos AS "GD_Ptos",
    da.gd_ptos * 0.25 AS "POND_GD",

    (da.ec_ptos * 0.10 +
     da.aa_ptos * 0.10 +
     da.ee_ptos * 0.35 +
     da.ta_ptos * 0.20 +
     da.gd_ptos * 0.25) AS "Desempeño",
     
    (da.ec_ptos * 0.10 + 
    da.aa_ptos * 0.10 + 
    da.ee_ptos * 0.35 + 
    da.ta_ptos * 0.20 + 
    da.gd_ptos * 0.25) - d.desempenio_annio_anterior
        AS "Variacion"

FROM DOCENTE d

JOIN PERSONA p 
    ON d.id_docente = p.id

JOIN AREA a 
    ON d.id_area = a.id

JOIN PERSONA pd 
    ON a.id_director = pd.id

LEFT JOIN DESEMPENNO_ACADEMICO da 
    ON da.id_docente = d.id_docente

JOIN CAMPUS c 
    ON d.id_campus = c.id

JOIN INSTITUCION i 
    ON c.id_institucion = i.id

JOIN DIRECCION dir 
    ON c.id_direccion = dir.id

JOIN COMUNA com 
    ON dir.id_comuna = com.id

JOIN PROVINCIA prov 
    ON com.id_provincia = prov.id

JOIN REGION r 
    ON prov.id_region = r.id

WHERE d.valor_hora > 9000
AND a.nombre IN ('ELECTRICIDAD', 'SALUD', 'QUÍMICA', 'DISEÑO', 'TELECOMUNICACIONES')
AND d.tipo_contrato = 'PLANTA'
ORDER BY a.nombre DESC, p.appat ASC;
/

    

--============================================================================--
-- CREACION DE TABLA A TRAVÉS DEL SELECT
--============================================================================--
CREATE TABLE DET_DESEMPENO_DOCENTE 
AS
SELECT 
    INITCAP(i.nombre)                                           AS "INSTITUCIÓN",
    INITCAP(c.nombre)                                           AS "CAMPUS",

    p.run || '-' || p.dv_run                                    AS "Rut",

    INITCAP(p.pnombre || ' ' || 
            p.snombre || ' ' || 
            p.appat || ' ' || 
            p.apmat)                                            AS "Docente",
        
    p.telefono_codigo_pais || ' ' || 
    p.telefono_area || ' ' || 
    SUBSTR(TO_CHAR(p.telefono_fijo), 1, 4) || ' ' || 
    SUBSTR(TO_CHAR(p.telefono_fijo), 5, 4)                      AS "Telefono fijo",
        
    p.telefono_codigo_pais || ' ' || 
    SUBSTR(TO_CHAR(p.telefono_celular), 1, 4) || ' ' || 
    SUBSTR(TO_CHAR(p.telefono_celular), 5, 4)                   AS "Telefono celular",
        
    INITCAP(dir.calle || ' ' || 
            dir.numero || ', ' || 
            com.nombre || ', ' || 
            prov.nombre || ', ' || 
            r.nombre) AS "DIRECCIÓN",

    UPPER(SUBSTR(pd.pnombre,1,1)) || '.' || 
        INITCAP(pd.appat)                                       AS "Director",
        
    INITCAP(a.nombre)                                           AS "Área",

    d.carga_semestre                                            AS "Carga Acad",
    d.valor_hora                                                AS "Valor Hora",

    (d.carga_semestre * d.valor_hora)                           AS "Salario",

    'El último desempeño docente fue ' || 
    d.desempenio_annio_anterior                                 AS "Desempeño Anterior",

    da.ec_ptos                                                  AS "EC_Ptos",
    da.ec_ptos * 0.10                                           AS "Pond_EC",
    da.aa_ptos                                                  AS "AA_Ptos",
    da.aa_ptos * 0.10                                           AS "Pond_AA",
    da.ee_ptos                                                  AS "EE_Ptos",
    da.ee_ptos * 0.35                                           AS "Pond_EE",
    da.ta_ptos                                                  AS "TA_Ptos",
    da.ta_ptos * 0.20                                           AS "Pond_TA",    
    da.gd_ptos                                                  AS "GD_Ptos",
    da.gd_ptos * 0.25                                           AS "POND_GD",

    (da.ec_ptos * 0.10 +
     da.aa_ptos * 0.10 +
     da.ee_ptos * 0.35 +
     da.ta_ptos * 0.20 +
     da.gd_ptos * 0.25)                                         AS "Desempeño",
     
    (da.ec_ptos * 0.10 + 
     da.aa_ptos * 0.10 + 
     da.ee_ptos * 0.35 + 
     da.ta_ptos * 0.20 + 
     da.gd_ptos * 0.25) - d.desempenio_annio_anterior           AS "Variacion"

FROM DOCENTE d
JOIN PERSONA p ON d.id_docente = p.id
JOIN AREA a ON d.id_area = a.id
JOIN PERSONA pd ON a.id_director = pd.id
LEFT JOIN DESEMPENNO_ACADEMICO da ON da.id_docente = d.id_docente
JOIN CAMPUS c ON d.id_campus = c.id
JOIN INSTITUCION i ON c.id_institucion = i.id
JOIN DIRECCION dir ON c.id_direccion = dir.id
JOIN COMUNA com ON dir.id_comuna = com.id
JOIN PROVINCIA prov ON com.id_provincia = prov.id
JOIN REGION r ON prov.id_region = r.id

WHERE d.valor_hora > 9000
AND a.nombre IN ('ELECTRICIDAD', 'SALUD', 'QUÍMICA', 'DISEÑO', 'TELECOMUNICACIONES')
AND d.tipo_contrato = 'PLANTA'
ORDER BY a.nombre DESC, p.appat ASC;


SELECT * FROM DET_DESEMPENO_DOCENTE

/
CREATE TABLE DET_EQUIPAMIENTO_DECLARADO
AS
SELECT
    INITCAP(td.nombre) || ' ' ||
    dep.numero || ' ubicado en piso ' || 
    dep.piso                                                         AS "SALA",
    
    'Uso por área ' || 
    INITCAP(asig.nombre)                                             AS "ÁREA DE USO",
    dep.capacidad_estudiantes                                        AS "CAPACIDAD",

    NVL(MAX(CASE WHEN eq.nombre = 'MESA'  
        THEN de.cantidad END), 0)                                    AS "MESAS",
    NVL(MAX(CASE WHEN eq.nombre = 'PC'    
        THEN de.cantidad END), 0)                                    AS "PC",
    NVL(MAX(CASE WHEN eq.nombre = 'MESON' 
        THEN de.cantidad END), 0)                                    AS "MESÓN",
    NVL(MAX(CASE WHEN eq.nombre = 'PANEL' 
        THEN de.cantidad END), 0)                                    AS "PANEL",
    NVL(MAX(CASE WHEN eq.nombre = 'CAMA'  
        THEN de.cantidad END), 0)                                    AS "CAMA",


    ROUND(
        NVL(MAX(CASE WHEN eq.nombre = 'MESA'  
            THEN de.cantidad END), 0) * 1.86 + 1.86   -- el docente siempre suma 1 puesto
        
        -- PC escritorio: cantidad × (1.86 + 0.44)
        + NVL(MAX(CASE WHEN eq.nombre = 'PC'    
            THEN de.cantidad END), 0) * 2.30
        
        -- Mesones: cantidad × (1.86 + 2.77)
        + NVL(MAX(CASE WHEN eq.nombre = 'MESON' 
            THEN de.cantidad END), 0) * 4.63
        
        -- Paneles: cantidad × 6.92
        + NVL(MAX(CASE WHEN eq.nombre = 'PANEL' 
            THEN de.cantidad END), 0) * 6.92
        
        -- Camas hospitalarias: cantidad × 5.87
        + NVL(MAX(CASE WHEN eq.nombre = 'CAMA'  
            THEN de.cantidad END), 0) * 5.87, 2) || ' m2'            AS "M2 MÍNIMO",

    dep.metros_cuadrados || ' m2'                                    AS "M2 ACTUAL",

    -- Diferencia (positivo = sobra espacio, negativo = falta)
    ROUND(
        dep.metros_cuadrados - (
            NVL(MAX(CASE WHEN eq.nombre = 'MESA'  
                THEN de.cantidad END), 0) * 1.86 + 1.86
            + NVL(MAX(CASE WHEN eq.nombre = 'PC'    
                THEN de.cantidad END), 0) * 2.30
            + NVL(MAX(CASE WHEN eq.nombre = 'MESON' 
                THEN de.cantidad END), 0) * 4.63
            + NVL(MAX(CASE WHEN eq.nombre = 'PANEL' 
                THEN de.cantidad END), 0) * 6.92
            + NVL(MAX(CASE WHEN eq.nombre = 'CAMA'  
                THEN de.cantidad END), 0) * 5.87),2) || ' m2'        AS "DIFERENCIA M2"

FROM DEPENDENCIA dep

JOIN TIPO_DEPENDENCIA td   ON dep.id_tipo_dependencia = td.id
JOIN ASIGNACION asig       ON dep.id_asignacion        = asig.id
JOIN DEPENDENCIA_EQUIPAMIENTO de ON de.id_dependencia  = dep.id
JOIN EQUIPAMIENTO eq       ON de.id_equipamiento       = eq.id

WHERE UPPER(asig.nombre) 
    NOT IN ('BIBLIOTECA', 'MATEMÁTICAS', 'FÍSICA', 'INGLÉS', 'TRANSVERSAL')
AND dep.capacidad_estudiantes > 4

GROUP BY
    td.nombre,
    dep.numero,
    dep.piso,
    asig.nombre,
    dep.capacidad_estudiantes,
    dep.metros_cuadrados

ORDER BY
    asig.nombre,
    td.nombre,
    dep.piso,
    dep.numero;

SELECT * FROM DET_EQUIPAMIENTO_DECLARADO;
