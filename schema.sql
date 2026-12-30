-- Esquema de Base de Datos (Unidad 1)
-- Sistema de Registro de Clientes y Solicitudes de Crédito

CREATE TABLE tipos_cliente (
    codigo VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(60) NOT NULL
);

CREATE TABLE lineas_credito (
    codigo VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL
);

CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    documento VARCHAR(20) NOT NULL UNIQUE,
    correo VARCHAR(120) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    tipo_cliente VARCHAR(20) NOT NULL REFERENCES tipos_cliente(codigo),
    antiguedad_anos INTEGER NOT NULL CHECK (antiguedad_anos >= 0 AND antiguedad_anos <= 80),
    fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE solicitudes_credito (
    id SERIAL PRIMARY KEY,
    solicitud_codigo VARCHAR(30) NOT NULL UNIQUE,
    cliente_id INTEGER NOT NULL REFERENCES clientes(id) ON DELETE RESTRICT,
    linea_credito VARCHAR(30) NOT NULL REFERENCES lineas_credito(codigo),
    monto NUMERIC(14, 2) NOT NULL CHECK (monto >= 100 AND monto <= 500000),
    plazo_meses INTEGER NOT NULL CHECK (plazo_meses IN (3, 6, 12, 24, 36)),
    moneda VARCHAR(3) NOT NULL CHECK (moneda IN ('USD', 'VES', 'EUR')),
    observaciones VARCHAR(400),
    acepta_politica BOOLEAN NOT NULL DEFAULT FALSE,
    estado VARCHAR(20) NOT NULL DEFAULT 'pendiente',
    fecha_solicitud TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
