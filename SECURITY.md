# Security Policy

## Principios de seguridad

FisioActive Portal manejará datos personales, datos clínicos, expedientes, documentos privados, firmas digitales, citas y potencialmente pagos. Por lo tanto, la seguridad y la privacidad son requisitos funcionales obligatorios, no características opcionales.

## Datos prohibidos en el repositorio

Nunca subir al repositorio:

- Archivos `.env` reales.
- Tokens, API keys, claves SMTP, secretos JWT o certificados privados.
- Bases de datos reales.
- Backups productivos.
- Expedientes clínicos reales.
- PDFs reales de pacientes.
- Firmas reales.
- Comprobantes de pago reales.
- Evidencia fotográfica clínica real.

## Reporte de vulnerabilidades

Cualquier hallazgo de seguridad debe documentarse en un issue privado o canal interno autorizado. No publicar detalles sensibles en issues públicos ni en commits.

## Reglas mínimas

- Todo acceso a expedientes debe estar protegido por autenticación y autorización.
- Todo cambio crítico debe auditarse.
- Las contraseñas deben almacenarse con hashing seguro, nunca en texto plano.
- Los archivos clínicos deben almacenarse en rutas privadas.
- Las APIs deben validar permisos por rol y por propiedad del recurso.
- No usar datos reales en desarrollo ni en pruebas.

## Severidad

- Crítica: exposición de datos clínicos, bypass de autenticación, acceso indebido a expedientes, filtración de secretos.
- Alta: escalamiento de privilegios, modificación no autorizada de citas o documentos, fallos en auditoría.
- Media: validaciones incompletas, errores de configuración, logs excesivos.
- Baja: problemas menores sin exposición de datos ni impacto clínico.
