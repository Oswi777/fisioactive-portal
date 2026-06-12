# Contributing Guide

## Flujo de trabajo

1. Crear una rama desde `develop`.
2. Implementar el cambio respetando `AGENTS.md`.
3. Agregar o actualizar pruebas.
4. Actualizar documentación si cambia comportamiento, entidades, endpoints, PDFs, permisos, reglas clínicas o flujos.
5. Abrir Pull Request.
6. Esperar revisión antes de fusionar.

## Convención de ramas

```txt
feature/nombre-del-modulo
fix/descripcion-del-error
hotfix/security-descripcion
docs/descripcion
refactor/descripcion
chore/descripcion
```

Ejemplos:

```txt
feature/agenda-inteligente
feature/expediente-electronico
fix/citas-duplicadas
hotfix/security-session-timeout
docs/api-conventions
```

## Convención de commits

Usar Conventional Commits:

```txt
feat: add appointment confirmation flow
fix: prevent duplicate appointment slots
docs: update clinical rules
chore: initialize repository structure
refactor: simplify patient repository
security: enforce patient record authorization
```

## Pull Requests

Todo PR debe incluir:

- Descripción clara del cambio.
- Módulo afectado.
- Criterios de aceptación.
- Pruebas realizadas.
- Riesgos clínicos, de seguridad o de negocio.
- Evidencia visual si cambia UI.

## Reglas obligatorias

- No hacer push directo a `main`.
- No subir secretos.
- No usar datos reales de pacientes.
- No romper flujos clínicos sin migración y documentación.
- No agregar dependencias sin justificación.
