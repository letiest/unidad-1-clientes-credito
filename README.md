# Unidad 1: Registro de Clientes y Solicitudes de Crédito

Proyecto sumativo final que consolida el **formulario web interactivo HTML5** con validación nativa y la estructura de **base de datos relacional** para la captura de clientes y solicitudes de crédito.

## Estructura del Repositorio

```text
unidad-1-clientes-credito/
├── README.md
├── formulario/
│   └── index.html
├── base-datos/
│   ├── schema.sql
│   └── seed.sql
└── evidencias/
    └── pruebas-validacion/
        └── guia-pruebas.md
```

## Cómo ejecutar el formulario

1. Abre `formulario/index.html` directamente en cualquier navegador moderno (no requiere servidor ni dependencias externas).
2. Completa los campos obligatorios y presiona **Validar y guardar**.
3. El sistema valida los formatos, almacena el registro en `localStorage` y genera el JSON estructurado listo para enviar al backend o BD.

## Base de Datos

1. Ejecuta `base-datos/schema.sql` en tu motor SQL (compatible con PostgreSQL).
2. Ejecuta `base-datos/seed.sql` para cargar los catálogos y registros de ejemplo. 
