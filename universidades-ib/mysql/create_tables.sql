CREATE DATABASE IF NOT EXISTS universidades_ib
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE universidades_ib;

CREATE TABLE universidades (
    TIPO            TEXT,
    ESTADO          TEXT,
    UNIVERSIDAD     TEXT,
    MODALIDAD       TEXT,
    CARRERA         TEXT,
    APERTURA        TEXT,
    PERIODOS        INT,
    ENFOQUE_PROGRAMA TEXT,
    -- etc...
    STATUS_Convenio TEXT
);
