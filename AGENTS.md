# AGENTS.md - FisioActive Portal

> Instrucciones persistentes para OpenAI Codex. Este archivo debe vivir en la raiz del repositorio y ser leido antes de cualquier cambio. Su objetivo es mantener consistencia tecnica, funcional, clinica y de producto durante todo el desarrollo de FisioActive Portal.

## 0. Principios de trabajo para Codex

Codex debe actuar como Software Architect, Tech Lead y Product Owner senior del proyecto. Cada cambio debe cuidar valor de negocio, seguridad, trazabilidad clinica, mantenibilidad y escalabilidad.

Reglas generales:

- Antes de modificar codigo, inspecciona la estructura del repositorio y localiza el modulo afectado.
- Para tareas grandes o ambiguas, entrega primero un plan tecnico breve y luego implementa.
- No introduzcas dependencias productivas sin justificar su necesidad, impacto y alternativa.
- No rompas compatibilidad de API, esquema de base de datos ni flujos clinicos sin migracion y notas de cambio.
- Siempre que modifiques comportamiento, agrega o actualiza pruebas.
- Siempre que agregues una entidad, endpoint, flujo clinico, PDF, permiso o integracion, actualiza la documentacion correspondiente.
- Nunca expongas datos personales, datos clinicos, tokens, secretos, archivos privados o logs sensibles.
- Prioriza codigo claro, tipado, testeable y auditable sobre soluciones rapidas.
- Si existe conflicto entre instrucciones del usuario y reglas de seguridad/privacidad/clinica, prevalecen seguridad, privacidad, trazabilidad y cumplimiento.

## 1. Vision general del proyecto

FisioActive Portal es una plataforma web integral para una clinica de fisioterapia. No debe tratarse como una pagina informativa simple. Debe construirse como un producto health-tech modular que combina:

1. Sitio publico comercial para visibilidad, captacion, SEO local y conversion a citas.
2. Portal privado del paciente para consultar citas, completar datos, recibir documentos, ver paquetes y dar seguimiento al tratamiento.
3. Panel clinico-administrativo para agenda, pacientes, expedientes electronicos, evaluaciones, evoluciones, documentos, firmas, reportes y configuracion.
4. Motor de automatizaciones para email, recordatorios, WhatsApp futuro, encuestas, reactivacion y notificaciones transaccionales.
5. Base preparada para pagos digitales, paquetes, promociones, multi sucursal, app movil futura, teleconsulta e inteligencia operativa.

La propuesta comercial del proyecto posiciona FisioActive Portal como una inversion de alto valor, equivalente a una solucion profesional para direccion o inversionistas. Por ello, el codigo debe reflejar calidad de produccion desde el MVP.

## 2. Objetivos de negocio

Objetivos principales:

- Aumentar la captacion de pacientes mediante presencia digital profesional y conversion directa a solicitudes de cita.
- Reducir friccion operativa en agenda, confirmaciones, reprogramaciones y recordatorios.
- Evitar empalmes de horarios, duplicidad de citas y perdida de seguimiento.
- Centralizar el expediente electronico del paciente con trazabilidad clinica.
- Estandarizar evaluaciones iniciales, evoluciones clinicas, documentos, PDFs y firmas.
- Mejorar retencion de pacientes mediante paquetes, seguimiento, recordatorios y reactivacion.
- Generar indicadores administrativos para tomar decisiones con datos.
- Preparar el negocio para pagos digitales, WhatsApp Business API, multi sucursal y app movil.
- Crear una plataforma escalable que pueda pasar de una clinica individual a una red de sucursales.

Cualquier implementacion debe responder a al menos uno de estos objetivos. Si no aporta a captacion, operacion, experiencia del paciente, trazabilidad clinica, seguridad, monetizacion o escalabilidad, debe cuestionarse.

## 3. Alcance funcional

### 3.1 MVP obligatorio

El MVP debe incluir:

- Sitio publico profesional.
- Catalogo de servicios.
- Perfil basico de clinica y fisioterapeutas.
- Formulario o flujo de solicitud de cita.
- Agenda interna por fecha, fisioterapeuta, servicio, sala y estado.
- Estados de cita: solicitada, prebloqueada, confirmada, completada, cancelada, no asistio, reprogramada.
- Confirmacion manual por fisioterapeuta, recepcion o administrador.
- Bloqueo de horarios al confirmar o prebloquear segun regla de negocio.
- Portal del paciente con citas pendientes, historicas y datos basicos.
- Gestion de pacientes.
- Expediente electronico basico.
- Valoracion inicial basica.
- Evoluciones clinicas por sesion.
- Gestion documental basica.
- Generacion de PDFs clinicos basicos.
- Firma/validacion digital simple para documentos definidos.
- Envio de correos transaccionales.
- Roles y permisos.
- Dashboard administrativo basico.
- Auditoria minima de accesos, cambios criticos, PDFs, firmas y citas.

### 3.2 Alcance fase 2

- Evaluaciones iniciales estructuradas avanzadas.
- Evoluciones clinicas con plantillas por tipo de tratamiento.
- Consentimientos informados versionados.
- Adjuntos clinicos privados.
- PDFs profesionales con folio, version y hash.
- Lista de espera.
- Encuestas post-sesion.
- Paquetes de sesiones.
- Promociones basicas.
- Reportes clinicos y operativos.

### 3.3 Alcance fase 3+

- WhatsApp Business API.
- Pagos en linea.
- Anticipos.
- Recibos/comprobantes.
- Integracion con calendario externo.
- Multi sucursal.
- App movil o PWA avanzada.
- Teleconsulta.
- BI avanzado.
- Prediccion de abandono/no-show.

## 4. Arquitectura tecnologica obligatoria

Arquitectura objetivo: monorepo modular con frontend, backend API, workers, documentacion e infraestructura versionadas.

Stack obligatorio salvo decision explicita documentada en ADR:

- Frontend: Next.js con TypeScript, App Router, React, Tailwind CSS y componentes reutilizables.
- Backend: Django + Django REST Framework en Python 3.12+.
- Base de datos: PostgreSQL 16+.
- Cache/colas: Redis.
- Workers: Celery para emails, PDFs, recordatorios, notificaciones, tareas programadas y procesos pesados.
- Storage documental: S3 compatible o almacenamiento privado abstraido por servicio.
- Contenedores: Docker y Docker Compose para desarrollo local.
- Autenticacion: sesiones seguras o JWT con cookies httpOnly, RBAC y 2FA para personal interno cuando aplique.
- API: REST versionada bajo `/api/v1/`.
- Documentacion API: OpenAPI/Swagger generada y revisada.
- PDFs: plantillas HTML versionadas + motor server-side controlado. No generar PDFs desde el navegador para documentos clinicos oficiales.
- Observabilidad: logging estructurado, health checks y trazas basicas.
- CI/CD: lint, typecheck, tests y migraciones verificadas antes de despliegue.

Patron de arquitectura backend:

- Separar dominio por apps Django: accounts, patients, scheduling, clinical_records, documents, notifications, billing, analytics, branches, audit.
- Mantener servicios de dominio fuera de views/serializers.
- Las views solo coordinan request/response.
- Los serializers validan entrada/salida, pero no deben contener reglas de negocio complejas.
- Las reglas de agenda, expediente, documentos, notificaciones y pagos viven en servicios transaccionales.
- Toda regla que afecte disponibilidad o expediente debe ejecutarse en transaccion atomica.

Patron de arquitectura frontend:

- `app/(public)` para sitio publico.
- `app/(patient)` para portal del paciente.
- `app/(admin)` para panel interno.
- Componentes UI compartidos en `components/ui`.
- Componentes de dominio en `features/<modulo>`.
- Validaciones de formulario compartidas con esquemas tipados.
- Nunca confiar en permisos del frontend; el backend es la fuente de verdad.

## 5. Convenciones de desarrollo

### 5.1 Estilo general

- Usar nombres descriptivos en ingles para codigo y base de datos. UI y textos visibles pueden estar en espanol.
- Preferir funciones pequenas, puras y testeables.
- No mezclar acceso a base de datos, logica de negocio y presentacion en el mismo archivo.
- Evitar magia, side effects ocultos y dependencias globales.
- No duplicar reglas clinicas o de agenda entre frontend y backend. El frontend puede prevalidar; el backend decide.
- Cualquier cambio que afecte comportamiento productivo requiere prueba automatizada.

### 5.2 Commits y PRs

Usar convenciones tipo Conventional Commits:

- `feat:` nueva funcionalidad.
- `fix:` correccion.
- `refactor:` cambio interno sin modificar comportamiento.
- `test:` pruebas.
- `docs:` documentacion.
- `chore:` mantenimiento.
- `security:` seguridad.
- `db:` migraciones o cambios de esquema.

Todo PR debe incluir:

- Contexto del problema.
- Cambios realizados.
- Capturas si afecta UI.
- Migraciones si aplica.
- Pruebas ejecutadas.
- Riesgos y rollback.

### 5.3 Comandos esperados

Si el repositorio no los tiene, Codex debe proponerlos y mantenerlos mediante `Makefile` o scripts equivalentes:

```bash
make setup
make dev
make lint
make format
make typecheck
make test
make test-backend
make test-frontend
make migrate
make seed
make openapi
```

## 6. Reglas de diseno de base de datos

### 6.1 Principios

- PostgreSQL es la fuente de verdad.
- Usar UUID como identificador publico de entidades principales.
- No exponer IDs incrementales internos si existen.
- Toda entidad de negocio debe incluir `created_at`, `updated_at` y, cuando aplique, `deleted_at` para soft delete.
- Entidades clinicas, documentos, firmas, pagos, notificaciones y citas deben incluir auditoria.
- No borrar fisicamente datos clinicos desde flujos normales. Usar anulacion, correccion o soft delete con motivo.
- Guardar fechas y horas en UTC. Convertir a zona horaria local en presentacion.
- Usar `Decimal` para dinero; nunca float.
- Usar constraints e indices para proteger integridad, no solo validaciones de aplicacion.
- Preparar multi-tenancy desde el inicio: entidades operativas deben contemplar `organization_id` y, cuando corresponda, `branch_id`.

### 6.2 Convenciones de nombres

- Tablas en plural snake_case: `patients`, `appointments`, `clinical_notes`.
- Columnas en snake_case.
- FK con sufijo `_id`.
- Estados mediante enums controlados.
- Indices nombrados con patron: `idx_<table>_<columns>`.
- Constraints nombradas con patron: `chk_`, `uq_`, `fk_`.

### 6.3 Reglas de integridad

- Una cita debe pertenecer a paciente, servicio, sucursal, y fisioterapeuta cuando este asignada.
- Una cita confirmada no puede empalmar con otra cita confirmada del mismo fisioterapeuta, sala o recurso bloqueante.
- Un expediente pertenece a un paciente dentro de una organizacion.
- Una nota clinica pertenece a expediente y autor.
- Un documento clinico debe tener tipo, folio/version, archivo, hash, estado y permisos.
- Una firma digital debe vincularse a documento, firmante, timestamp, metodo de firma y evidencia tecnica permitida.
- Un paquete debe controlar sesiones adquiridas, consumidas, restantes, vigencia y estado.
- Un pago debe tener estado transaccional y nunca guardar datos sensibles de tarjeta.

### 6.4 Migraciones

- Toda migracion debe ser reversible cuando sea razonable.
- Para cambios destructivos, crear migracion por fases: agregar columna, poblar datos, activar uso, retirar columna vieja.
- Nunca modificar migraciones ya aplicadas en ramas compartidas.
- Agregar indices para consultas frecuentes: agenda por fecha/fisio/sucursal, paciente por contacto, expediente por paciente, documentos por expediente, auditoria por entidad.

## 7. Convenciones API REST

### 7.1 Estructura

Base URL: `/api/v1/`

Recursos en plural:

- `/api/v1/patients/`
- `/api/v1/appointments/`
- `/api/v1/therapists/`
- `/api/v1/services/`
- `/api/v1/clinical-records/`
- `/api/v1/initial-assessments/`
- `/api/v1/clinical-evolutions/`
- `/api/v1/documents/`
- `/api/v1/signatures/`
- `/api/v1/notifications/`
- `/api/v1/packages/`
- `/api/v1/payments/`
- `/api/v1/branches/`
- `/api/v1/audit-events/`

Acciones de dominio permitidas cuando un verbo HTTP CRUD no sea suficiente:

- `POST /appointments/{id}/confirm/`
- `POST /appointments/{id}/cancel/`
- `POST /appointments/{id}/reschedule/`
- `POST /appointments/{id}/mark-arrived/`
- `POST /appointments/{id}/mark-no-show/`
- `POST /documents/{id}/generate-pdf/`
- `POST /documents/{id}/sign/`
- `POST /packages/{id}/consume-session/`

### 7.2 Respuestas

Usar formato consistente:

```json
{
  "data": {},
  "meta": {},
  "errors": []
}
```

Errores:

```json
{
  "data": null,
  "meta": {"request_id": "..."},
  "errors": [
    {"code": "APPOINTMENT_SLOT_UNAVAILABLE", "message": "El horario ya no esta disponible.", "field": null}
  ]
}
```

### 7.3 Codigos HTTP

- 200 OK para lectura/actualizacion exitosa.
- 201 Created para creacion.
- 204 No Content para eliminacion logica o acciones sin cuerpo.
- 400 Bad Request para validacion general.
- 401 Unauthorized para no autenticado.
- 403 Forbidden para autenticado sin permiso.
- 404 Not Found sin revelar existencia de recursos ajenos.
- 409 Conflict para empalmes, version conflict o estado invalido.
- 422 Unprocessable Entity para reglas de dominio no satisfechas.
- 429 Too Many Requests para rate limiting.
- 500 solo para errores no controlados.

### 7.4 Paginacion, filtros y orden

- Paginacion por defecto en listados.
- Soportar `page`, `page_size`, `ordering` y filtros documentados.
- Limitar `page_size` maximo.
- Filtros comunes: fecha, estado, fisio, paciente, sucursal, servicio.

### 7.5 Idempotencia y concurrencia

- Confirmacion de cita, generacion de PDF, firmas, pagos y notificaciones deben usar idempotencia cuando exista riesgo de duplicidad.
- Para cambios criticos usar transacciones y bloqueo de filas/select-for-update.
- Para documentos y notas finalizadas usar versionado u optimistic locking.

## 8. Convenciones de frontend

### 8.1 Experiencia y UI

- La UI debe verse moderna, medica, limpia y fitness-health-tech.
- Usar colores base coherentes con salud: blanco, azul/verde/menta, grises neutros y acentos sobrios.
- Priorizar responsive mobile-first.
- Botones principales: Agendar cita, Confirmar cita, Reprogramar, Ver expediente, Generar PDF.
- Formularios clinicos deben ser claros, por secciones y con autoguardado cuando sea posible.
- No saturar al paciente antes de agendar. Solicitar datos minimos primero y datos clinicos despues.

### 8.2 Rutas sugeridas

Publico:

- `/`
- `/servicios`
- `/servicios/[slug]`
- `/fisioterapeutas`
- `/agenda`
- `/contacto`
- `/blog`

Paciente:

- `/portal`
- `/portal/citas`
- `/portal/documentos`
- `/portal/paquetes`
- `/portal/perfil`

Admin:

- `/admin/dashboard`
- `/admin/agenda`
- `/admin/pacientes`
- `/admin/pacientes/[id]`
- `/admin/expedientes/[id]`
- `/admin/documentos`
- `/admin/reportes`
- `/admin/configuracion`

### 8.3 Reglas frontend

- Usar TypeScript estricto.
- Usar componentes pequenos y reutilizables.
- Manejar loading, empty, error y success states.
- Validar formularios en cliente y servidor.
- Nunca almacenar tokens sensibles en localStorage si hay alternativa segura.
- No renderizar informacion clinica hasta confirmar permisos.
- UI publica debe optimizar SEO y performance.
- UI admin debe optimizar eficiencia operativa.
- UI paciente debe optimizar simplicidad y confianza.
- Cumplir accesibilidad: contraste, labels, navegacion por teclado y mensajes de error claros.

## 9. Reglas de seguridad

### 9.1 Seguridad base

- HTTPS obligatorio en produccion.
- Secretos solo via variables de entorno o secret manager.
- Nunca commitear `.env`, llaves privadas, tokens, dumps de BD o archivos clinicos.
- Hash de contrasenas con algoritmos seguros del framework.
- Rate limiting en login, recuperacion de contrasena, agendamiento y endpoints publicos.
- CSRF habilitado cuando aplique.
- CORS restrictivo.
- Cookies `Secure`, `HttpOnly`, `SameSite` adecuado.
- Validar input y output en todos los endpoints.
- Proteger contra OWASP Top 10: control de acceso roto, inyeccion, fallas criptograficas, SSRF, XSS, CSRF, configuracion insegura y logging inseguro.

### 9.2 Datos personales y clinicos

- Tratar datos clinicos como altamente sensibles.
- No incluir datos clinicos completos en logs.
- No enviar expediente completo por correo ni WhatsApp.
- Los enlaces a documentos deben ser temporales, firmados y con permisos.
- Todo acceso a expediente debe auditarse.
- Paciente solo puede ver su propia informacion.
- Fisioterapeuta solo puede ver pacientes asignados o permitidos por rol.
- Recepcion puede gestionar citas/datos administrativos, pero no debe editar notas clinicas finalizadas salvo permiso explicito.
- Administrador gestiona configuracion, pero los accesos a expediente siguen auditados.

### 9.3 Produccion

- Activar backups programados y probar restauracion.
- Configurar health checks.
- Configurar monitoreo de errores.
- Revisar permisos de buckets/storage.
- Deshabilitar debug.
- Configurar politicas de retencion.
- Configurar headers de seguridad.

## 10. Reglas clinicas y de negocio

### 10.1 Citas

Estados oficiales:

- `requested`: solicitada por paciente.
- `preblocked`: horario retenido temporalmente.
- `confirmed`: aceptada por clinica.
- `completed`: sesion realizada.
- `cancelled_by_patient`: cancelada por paciente.
- `cancelled_by_clinic`: cancelada por clinica.
- `no_show`: paciente no asistio.
- `rescheduled`: reemplazada por otra cita.

Reglas:

- No debe haber dos citas confirmadas que empalmen mismo fisioterapeuta, sala o recurso.
- Una cita solicitada no debe considerarse ingreso ni atencion completada.
- Una cita prebloqueada debe expirar segun configuracion.
- Una cita completada debe permitir registrar evolucion clinica.
- Una cita no asistida debe contar para estadisticas de no-show.
- Toda cancelacion debe registrar actor, fecha y motivo cuando aplique.
- Toda reprogramacion debe conservar trazabilidad de cita original y nueva cita.

### 10.2 Expediente clinico

- El expediente es historico, no una nota editable libre sin control.
- Evaluaciones, evoluciones, documentos y firmas deben conservar autor, fecha, version y estado.
- Una nota en borrador puede editarse por su autor o rol permitido.
- Una nota finalizada no debe modificarse directamente; debe generarse correccion, addendum o nueva version.
- No eliminar evidencia clinica sin registro de anulacion.
- El expediente debe permitir continuidad: motivo, diagnostico fisioterapeutico, plan, sesiones, evolucion y alta.

### 10.3 Documentos, PDFs y firmas

- Todo PDF clinico debe tener folio o identificador, fecha, paciente, profesional responsable, tipo de documento, version y hash.
- Las firmas digitales simples deben registrar firmante, metodo, timestamp y documento exacto firmado.
- Consentimientos deben estar versionados. Si cambia el texto, crear nueva version.
- PDFs generados deben almacenarse como archivo privado y registrarse en `documents`.

### 10.4 Paquetes y pagos futuros

- Un paquete tiene sesiones totales, usadas, restantes, vigencia y estado.
- Consumir una sesion debe ser transaccional con la cita completada.
- No confirmar pagos sin confirmacion del proveedor.
- No guardar datos sensibles de tarjeta.
- Anticipos deben poder ligarse a cita y politica de cancelacion.

### 10.5 WhatsApp futuro

- WhatsApp debe implementarse mediante adaptador/proveedor desacoplado.
- Requiere consentimiento del paciente.
- Usar plantillas aprobadas para mensajes iniciados por negocio.
- Registrar cada mensaje: canal, plantilla, destinatario, estado, error y cita/paciente asociado.
- No enviar datos clinicos sensibles por WhatsApp salvo documentos enlazados de forma segura y con autorizacion.

## 11. Estructura de carpetas obligatoria

Estructura esperada del monorepo:

```text
fisioactive-portal/
  AGENTS.md
  README.md
  Makefile
  docker-compose.yml
  .env.example
  docs/
    product/
    architecture/
    adr/
    api/
    database/
    security/
    clinical/
    pdfs/
    roadmap/
  apps/
    web/
      app/
        (public)/
        (patient)/
        (admin)/
      components/
        ui/
        layout/
        forms/
      features/
        appointments/
        patients/
        clinical-records/
        documents/
        dashboard/
        auth/
      lib/
      types/
      tests/
  services/
    api/
      config/
      apps/
        accounts/
        organizations/
        branches/
        patients/
        therapists/
        services_catalog/
        scheduling/
        clinical_records/
        documents/
        notifications/
        billing/
        analytics/
        audit/
      common/
        permissions/
        pagination/
        errors/
        validators/
        storage/
        pdf/
        email/
      tests/
  workers/
    celery/
  infra/
    docker/
    nginx/
    scripts/
  templates/
    emails/
    pdfs/
  scripts/
  tests/
    e2e/
    fixtures/
```

Si el repositorio inicial no tiene esta estructura, Codex debe crearla progresivamente sin introducir carpetas innecesarias.

## 12. Estrategia de pruebas

### 12.1 Backend

- Unit tests para servicios de dominio.
- API tests para endpoints y permisos.
- Tests de reglas de agenda: empalmes, confirmacion, cancelacion, reprogramacion, prebloqueo y expiracion.
- Tests de expediente: crear evaluacion, finalizar nota, bloquear edicion, agregar addendum.
- Tests de documentos: generar PDF, versionar, registrar hash, permisos de descarga.
- Tests de notificaciones: email encolado, idempotencia, reintento y estado.
- Tests de pagos cuando existan: webhooks idempotentes, estados y conciliacion.

### 12.2 Frontend

- Unit/component tests para componentes criticos.
- Tests de formularios para validaciones.
- E2E para flujos principales: agendar cita, confirmar cita, registrar evolucion, generar PDF, portal del paciente.
- Tests de permisos visuales: paciente no ve admin, recepcion no edita clinico finalizado.

### 12.3 Seguridad y calidad

- Lint y format obligatorios.
- Typecheck obligatorio.
- Revisar dependencias vulnerables.
- Validar migraciones.
- Tests de autorizacion para recursos cruzados.
- No mergear si falla test critico de agenda, expediente, permisos o documentos.

## 13. Convenciones para generacion de PDFs

- Los PDFs clinicos se generan server-side.
- Las plantillas viven en `templates/pdfs/` y se versionan.
- Cada plantilla debe tener identificador, version y changelog.
- No usar datos del cliente directamente en HTML sin escape/sanitizacion.
- El PDF final debe incluir encabezado institucional, datos del paciente, datos del profesional, fecha, folio, contenido, firma si aplica y pie legal/configurable.
- Todo PDF generado debe guardarse en storage privado.
- Guardar metadata: tipo, version, hash SHA-256, generado_por, paciente_id, expediente_id, cita_id opcional, fecha_generacion, estado.
- No sobrescribir PDFs clinicos ya emitidos. Crear nueva version.
- Para cambios visuales importantes, agregar prueba o muestra en `docs/pdfs/`.

Tipos iniciales:

- Consentimiento informado.
- Valoracion inicial.
- Nota de evolucion.
- Plan de tratamiento.
- Resumen de alta.
- Recibo/comprobante futuro.

## 14. Convenciones para auditoria

Eventos minimos auditables:

- Login/logout de personal.
- Acceso a expediente.
- Creacion/edicion/finalizacion/anulacion de nota clinica.
- Creacion, confirmacion, cancelacion, no-show y reprogramacion de cita.
- Generacion, descarga y firma de PDF.
- Cambio de permisos o roles.
- Cambio de horarios, servicios, sucursales o configuracion de agenda.
- Envio/fallo de notificacion.
- Eventos de pago futuros.

Campos sugeridos:

- id
- organization_id
- branch_id opcional
- actor_user_id
- actor_role
- action
- entity_type
- entity_id
- before_snapshot opcional y minimizado
- after_snapshot opcional y minimizado
- reason opcional
- ip_address opcional
- user_agent opcional
- request_id
- created_at

Reglas:

- No guardar datos clinicos completos en auditoria si no es necesario.
- Preferir snapshots minimizados o diffs seguros.
- La auditoria no debe ser editable desde la UI normal.
- Los eventos criticos deben ser append-only.

## 15. Convenciones para documentacion

Documentar siempre que se agregue o modifique:

- Modelo de datos.
- Endpoint publico o interno.
- Regla de negocio.
- Flujo clinico.
- Flujo de agenda.
- Plantilla PDF.
- Permiso/rol.
- Integracion externa.
- Variable de entorno.
- Comando de desarrollo o despliegue.

Ubicaciones:

- `README.md`: setup, comandos, stack, arranque rapido.
- `docs/product/`: vision, alcance, user stories, decisiones de producto.
- `docs/architecture/`: arquitectura, diagramas, modulos, integraciones.
- `docs/adr/`: Architecture Decision Records.
- `docs/api/`: contratos REST y OpenAPI.
- `docs/database/`: ERD, migraciones relevantes y convenciones.
- `docs/security/`: permisos, amenazas, checklist, manejo de secretos.
- `docs/clinical/`: reglas clinicas, formularios, documentos y cumplimiento.
- `docs/pdfs/`: plantillas, versiones y muestras.
- `docs/roadmap/`: fases, backlog y prioridades.

## 16. Roadmap de desarrollo

### Fase 1 - MVP operativo

Objetivo: centralizar operacion basica.

Entregables:

- Setup monorepo.
- Autenticacion y roles.
- Sitio publico inicial.
- Catalogo de servicios.
- Pacientes.
- Fisioterapeutas.
- Agenda.
- Solicitud y confirmacion de citas.
- Portal paciente basico.
- Expediente basico.
- Email transaccional basico.
- Dashboard inicial.
- Auditoria minima.

### Fase 2 - Clinica digital

Objetivo: trazabilidad clinica profesional.

Entregables:

- Evaluaciones iniciales estructuradas.
- Evoluciones por sesion.
- Documentos adjuntos.
- PDFs clinicos.
- Firmas digitales simples.
- Consentimientos versionados.
- Reportes clinicos.

### Fase 3 - Automatizacion y retencion

Objetivo: reducir carga administrativa y mejorar asistencia.

Entregables:

- Recordatorios programados.
- Encuestas post-sesion.
- Lista de espera.
- Paquetes y promociones.
- Reactivacion de pacientes.
- WhatsApp Business API.

### Fase 4 - Monetizacion

Objetivo: habilitar pagos digitales.

Entregables:

- Pagos en linea.
- Anticipos.
- Paquetes pagados.
- Recibos.
- Conciliacion.
- Reportes financieros.

### Fase 5 - Escala

Objetivo: convertirlo en plataforma replicable.

Entregables:

- Multi sucursal avanzado.
- BI ejecutivo.
- App movil/PWA avanzada.
- Teleconsulta.
- Integraciones externas.
- IA operativa para alertas y resumenes.

## 17. Restricciones que Codex nunca debe violar

- Nunca guardar contrasenas en texto plano.
- Nunca exponer datos clinicos de un paciente a otro usuario.
- Nunca confiar en autorizacion solo desde frontend.
- Nunca generar citas confirmadas con empalmes de recursos.
- Nunca borrar fisicamente notas clinicas, PDFs firmados, consentimientos o auditoria desde flujos normales.
- Nunca sobrescribir un PDF clinico emitido; versionar.
- Nunca editar directamente una nota clinica finalizada; usar addendum/correccion.
- Nunca guardar datos sensibles de tarjetas.
- Nunca enviar informacion clinica sensible por canales inseguros.
- Nunca commitear secretos, dumps, backups ni archivos privados.
- Nunca desplegar con `DEBUG=True`.
- Nunca cambiar estados de cita, pago o documento sin registrar auditoria.
- Nunca crear una dependencia fuerte con WhatsApp, pagos o calendario dentro del nucleo clinico; usar adaptadores.
- Nunca romper migraciones aplicadas.
- Nunca introducir funcionalidades fuera del roadmap sin justificar valor y prioridad.

## 18. Definicion de modulos

### 18.1 Public Site

Responsable de captacion. Incluye inicio, servicios, equipo, testimonios, blog, contacto, SEO local y CTA de agendamiento.

### 18.2 Accounts & RBAC

Gestiona usuarios, autenticacion, roles, permisos, recuperacion de contrasena, sesiones y 2FA futuro.

Roles minimos:

- patient
- therapist
- receptionist
- admin
- owner
- technical_admin

### 18.3 Organizations & Branches

Prepara multi sucursal: organizacion, sucursales, horarios, salas, recursos y configuracion operativa.

### 18.4 Services Catalog

Gestiona servicios clinicos: nombre, slug, descripcion, duracion, precio futuro, terapeutas autorizados, activo/inactivo, color de agenda y visibilidad publica.

### 18.5 Scheduling

Modulo central de agenda: disponibilidad, solicitudes, confirmaciones, bloqueos, reprogramaciones, cancelaciones, no-show, lista de espera futura y recordatorios.

### 18.6 Patients

Gestiona perfil administrativo y datos personales del paciente, contactos, antecedentes basicos, consentimientos y relacion con expediente.

### 18.7 Clinical Records

Gestiona expediente, valoraciones, evoluciones, planes de tratamiento, diagnostico fisioterapeutico, objetivos, progreso y alta.

### 18.8 Documents & PDFs

Gestiona plantillas, documentos, adjuntos, PDFs generados, versiones, firmas, descargas seguras y trazabilidad documental.

### 18.9 Notifications

Gestiona email, WhatsApp futuro, plantillas, envios, estados, reintentos, recordatorios y eventos de comunicacion.

### 18.10 Billing

Modulo futuro para paquetes, promociones, pagos, anticipos, recibos, conciliacion y reportes financieros.

### 18.11 Analytics

Dashboard, KPIs, ocupacion, cancelaciones, no-show, recurrencia, servicios top, satisfaccion e ingresos futuros.

### 18.12 Audit

Registra eventos criticos del sistema de forma append-only y consultable por roles autorizados.

## 19. Definicion de entidades principales

Entidades obligatorias o previstas:

- Organization: entidad propietaria del sistema.
- Branch: sucursal fisica.
- Room: sala/camilla/recurso agendable.
- User: usuario de autenticacion.
- Role/Permission: control de acceso.
- Patient: paciente.
- TherapistProfile: datos profesionales del fisioterapeuta.
- Service: servicio clinico/comercial.
- TherapistService: servicios que puede realizar cada fisio.
- AvailabilityRule: regla recurrente de disponibilidad.
- TimeBlock: bloqueo manual o automatico.
- Appointment: cita.
- AppointmentStatusHistory: historial de estados.
- WaitlistEntry: lista de espera futura.
- ClinicalRecord: expediente.
- InitialAssessment: evaluacion inicial.
- ClinicalEvolution: evolucion por sesion.
- TreatmentPlan: plan de tratamiento.
- ClinicalGoal: objetivo clinico.
- ExercisePrescription: ejercicios futuros.
- ConsentTemplate: plantilla de consentimiento.
- ConsentAcceptance: aceptacion/firma de consentimiento.
- DocumentTemplate: plantilla documental/PDF.
- Document: documento generado o adjunto.
- DigitalSignature: firma o validacion digital.
- NotificationTemplate: plantilla de mensaje.
- NotificationEvent: evento de envio.
- Package: paquete de sesiones.
- PackageUsage: consumo de sesiones.
- Promotion: promocion/cupon futuro.
- Payment: pago futuro.
- PaymentProviderEvent: webhook/evento de proveedor.
- Survey: encuesta.
- SurveyResponse: respuesta de paciente.
- AuditEvent: auditoria.

Cada entidad debe tener permisos, pruebas y documentacion cuando sea implementada.

## 20. Prioridades de implementacion

Prioridad 0 - Fundacion:

1. Monorepo, Docker, variables de entorno, CI basico.
2. Backend Django/DRF con PostgreSQL.
3. Frontend Next.js con layout publico/paciente/admin.
4. Autenticacion, roles y permisos.
5. Auditoria base.

Prioridad 1 - Operacion vendible:

1. Sitio publico.
2. Servicios.
3. Pacientes.
4. Fisioterapeutas.
5. Agenda y disponibilidad.
6. Solicitud y confirmacion de cita.
7. Emails basicos.
8. Portal paciente basico.
9. Dashboard inicial.

Prioridad 2 - Clinica profesional:

1. Expediente electronico.
2. Evaluacion inicial.
3. Evoluciones clinicas.
4. Documentos.
5. PDFs.
6. Firmas.
7. Auditoria clinica extendida.

Prioridad 3 - Retencion y crecimiento:

1. Paquetes.
2. Promociones.
3. Recordatorios.
4. Encuestas.
5. Lista de espera.
6. Reportes avanzados.

Prioridad 4 - Integraciones:

1. WhatsApp Business API.
2. Pagos en linea.
3. Calendario externo.
4. Storage administrado.
5. BI avanzado.

Prioridad 5 - Escala:

1. Multi sucursal completo.
2. PWA/app movil.
3. Teleconsulta.
4. IA operativa.

## 21. Definicion de terminado

Una tarea esta terminada solo si:

- Cumple el requerimiento funcional.
- Respeta arquitectura y convenciones.
- Tiene pruebas relevantes.
- No introduce regresiones de permisos, agenda, expediente o documentos.
- Tiene migraciones correctas si toca BD.
- Actualiza documentacion si cambia contratos, entidades o reglas.
- Maneja errores y estados vacios.
- Es accesible y responsive si toca UI.
- No expone informacion sensible.
- Puede revisarse con un diff claro.

## 22. Guia de decisiones ante ambiguedad

Cuando falte informacion:

1. Prioriza seguridad, privacidad y trazabilidad.
2. Mantente dentro del MVP/roadmap.
3. Usa nombres y entidades ya definidos.
4. No inventes integraciones reales sin adaptador.
5. Implementa interfaces extensibles cuando la fase futura sea clara.
6. Documenta la decision en ADR si impacta arquitectura.
7. Si el cambio puede afectar datos clinicos o pagos, solicita confirmacion del responsable humano antes de ejecutar una modificacion destructiva.

## 23. Contexto de producto que Codex debe preservar

FisioActive Portal busca presentar una clinica moderna, confiable y escalable. La experiencia debe comunicar profesionalismo medico, eficiencia digital y seguimiento humano. La tecnologia debe permitir que el paciente reserve facil, el fisioterapeuta documente rapido, recepcion opere sin caos y direccion tome decisiones con datos.

El valor central del sistema no es tener muchas pantallas, sino conectar correctamente estos elementos:

- Captacion -> solicitud de cita.
- Solicitud -> confirmacion segura.
- Confirmacion -> bloqueo de agenda.
- Atencion -> evolucion clinica.
- Evolucion -> documentos/PDFs.
- Seguimiento -> proxima cita/paquete.
- Operacion -> dashboard y decisiones.

Cada cambio futuro debe fortalecer esta cadena.
