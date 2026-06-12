# Architecture - FisioActive Portal

## Principio general

La arquitectura debe ser modular, segura, auditable y preparada para crecimiento futuro. El sistema debe separar claramente frontend, backend, base de datos, almacenamiento, servicios externos, auditoría y notificaciones.

## Capas

1. Frontend web.
2. API backend.
3. Dominio y reglas de negocio.
4. Persistencia.
5. Servicios externos.
6. Auditoría.
7. Observabilidad.

## Componentes

- Portal público.
- Portal del paciente.
- Panel administrativo.
- API REST versionada.
- Base de datos relacional.
- Almacenamiento privado de documentos.
- Servicio de generación de PDFs.
- Servicio de notificaciones.
- Servicio de auditoría.

## Reglas arquitectónicas

- No mezclar lógica clínica directamente en componentes de UI.
- No acceder a base de datos desde frontend.
- No exponer IDs sensibles sin autorización.
- No generar PDFs sin registrar auditoría.
- No consultar expedientes sin validar rol y propiedad del recurso.

## Ambientes

- Local.
- Desarrollo.
- Staging.
- Producción.

Cada ambiente debe tener variables, base de datos y almacenamiento separados.
