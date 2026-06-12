# Database Design - FisioActive Portal

## Principios

- Usar base de datos relacional.
- Usar migraciones versionadas.
- Todas las tablas críticas deben tener auditoría básica.
- Preferir eliminación lógica en datos clínicos y administrativos importantes.
- Usar llaves foráneas y restricciones explícitas.
- Usar índices para búsquedas frecuentes.

## Convención de nombres

- Tablas en plural y snake_case.
- Columnas en snake_case.
- Llaves primarias: `id`.
- Llaves foráneas: `{entity}_id`.
- Timestamps: `created_at`, `updated_at`, `deleted_at`.
- Auditoría: `created_by`, `updated_by`, `deleted_by` cuando aplique.

## Entidades base

- users
- roles
- permissions
- patients
- physiotherapists
- services
- appointments
- appointment_status_history
- clinical_records
- initial_evaluations
- clinical_evolutions
- documents
- digital_signatures
- notifications
- packages
- package_sessions
- payments
- audit_logs
- branches

## Reglas clínicas

- Las evoluciones clínicas no deben eliminarse físicamente.
- Los documentos firmados no deben sobrescribirse.
- Las citas confirmadas deben bloquear disponibilidad.
- Cada acceso a expediente debe poder auditarse.
- Cada PDF clínico debe tener folio, fecha, autor y referencia al paciente.
