# Audit Logging - FisioActive Portal

## Objetivo

Garantizar trazabilidad sobre acciones críticas del sistema, especialmente aquellas relacionadas con datos clínicos, documentos, citas, pagos futuros y seguridad.

## Eventos obligatorios

- Inicio de sesión.
- Cierre de sesión.
- Fallos de autenticación.
- Creación, edición o desactivación de usuario.
- Creación o edición de paciente.
- Acceso a expediente.
- Creación de evaluación inicial.
- Creación de evolución clínica.
- Generación de PDF.
- Descarga de PDF.
- Firma digital.
- Creación, confirmación, cancelación o reprogramación de cita.
- Cambio de estado de pago futuro.
- Cambios de permisos o roles.

## Campos mínimos

- id
- actor_user_id
- action
- entity_type
- entity_id
- ip_address
- user_agent
- metadata
- created_at

## Reglas

- No guardar secretos en audit logs.
- No guardar datos clínicos completos si no es necesario.
- Guardar referencias y metadatos suficientes para trazabilidad.
