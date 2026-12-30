-- Datos de prueba (Unidad 1)

INSERT INTO tipos_cliente (codigo, nombre) VALUES
    ('natural', 'Persona Natural'),
    ('juridica', 'Persona Jurídica'),
    ('pyme', 'PYME / Comercial');

INSERT INTO lineas_credito (codigo, nombre) VALUES
    ('capital_trabajo', 'Capital de Trabajo'),
    ('inventario', 'Compra de Inventario'),
    ('equipamiento', 'Equipamiento / Maquinaria'),
    ('linea_rotativa', 'Línea Rotativa');

INSERT INTO clientes (nombre, documento, correo, telefono, tipo_cliente, antiguedad_anos) VALUES
    ('Inversiones Andes C.A.', 'J-12345678-9', 'contacto@andes.example.com', '0414-5550101', 'juridica', 6),
    ('Carlos Pérez', 'V-18543210', 'carlos.perez@example.com', '0412-5550202', 'natural', 3);

INSERT INTO solicitudes_credito (solicitud_codigo, cliente_id, linea_credito, monto, plazo_meses, moneda, observaciones, acepta_politica)
VALUES
    ('SOL-1735560000001', 1, 'capital_trabajo', 15000.00, 12, 'USD', 'Reposición de inventario Q1', TRUE),
    ('SOL-1735560000002', 2, 'equipamiento', 2500.00, 6, 'USD', 'Compra de equipo de computación', TRUE);
