# ADR-0001: Arquitectura inicial de FisioActive Portal

## Estado

Aceptado.

## Contexto

FisioActive Portal requiere una plataforma web para agenda, portal del paciente, expediente electrónico, evaluaciones, evoluciones clínicas, documentos, PDFs, firmas, notificaciones y futuras integraciones con WhatsApp, pagos, multi sucursal y app móvil.

## Decisión

Se adoptará una arquitectura modular con separación entre frontend, backend, base de datos, almacenamiento privado, servicios externos, auditoría y documentación técnica.

## Consecuencias positivas

- Mayor mantenibilidad.
- Mejor separación de responsabilidades.
- Preparación para crecimiento futuro.
- Mayor control de seguridad.
- Mejor trazabilidad clínica.

## Consecuencias negativas

- Requiere más disciplina documental.
- Requiere mayor cuidado en permisos y arquitectura.
- Requiere pruebas desde etapas tempranas.
