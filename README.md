# FisioActive Portal

Plataforma web integral para clínicas de fisioterapia. El sistema centraliza sitio público, agenda inteligente, portal del paciente, expediente electrónico, evaluaciones iniciales, evoluciones clínicas, gestión documental, firmas digitales, notificaciones, dashboard administrativo y futuras integraciones con WhatsApp, pagos en línea, multi sucursal y app móvil.

## Objetivo del proyecto

Construir una plataforma profesional, segura y escalable para digitalizar la operación clínica y administrativa de FisioActive, mejorando la captación de pacientes, la gestión de citas, el seguimiento clínico y la trazabilidad documental.

## Módulos principales

- Portal público comercial.
- Agenda inteligente.
- Portal del paciente.
- Expediente electrónico.
- Evaluaciones iniciales.
- Evoluciones clínicas.
- Gestión documental.
- Generación de PDFs.
- Firmas digitales.
- Notificaciones por correo.
- WhatsApp Business API futura.
- Paquetes y promociones.
- Dashboard administrativo.
- Estadísticas operativas.
- Multi sucursal futura.
- App móvil futura.

## Estructura del repositorio

```txt
fisioactive-portal/
├── AGENTS.md
├── README.md
├── .gitignore
├── .env.example
├── LICENSE
├── SECURITY.md
├── CONTRIBUTING.md
├── CHANGELOG.md
├── CODEOWNERS
├── docker-compose.yml
├── docs/
├── .github/
├── backend/
├── frontend/
├── database/
├── infrastructure/
└── tests/
```

## Stack tecnológico

El stack definitivo debe respetar lo indicado en `AGENTS.md`. Antes de inicializar frontend o backend, revisar:

- Arquitectura obligatoria.
- Convenciones de API REST.
- Reglas de base de datos.
- Reglas clínicas.
- Reglas de seguridad.
- Convenciones de auditoría.

## Primeros pasos

1. Clonar el repositorio.
2. Copiar `.env.example` como `.env` en ambiente local.
3. Configurar variables reales solo en local o en el proveedor de despliegue.
4. Nunca subir archivos `.env`, datos reales de pacientes, documentos clínicos reales ni credenciales.
5. Crear ramas de trabajo desde `develop`.
6. Abrir Pull Request para integrar cambios.

## Comandos iniciales sugeridos

```bash
git checkout -b develop
git push -u origin develop
```

Cuando se defina el stack técnico, este README deberá actualizarse con instrucciones específicas de instalación, ejecución, pruebas y despliegue.

## Documentación

La documentación técnica y funcional vive en `/docs`.

## Instrucciones para Codex

Codex debe leer y respetar `AGENTS.md` antes de realizar cualquier cambio.
