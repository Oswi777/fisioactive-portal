# Security and Privacy - FisioActive Portal

## Datos sensibles

El sistema manejará datos personales y datos clínicos. Todo diseño debe asumir que estos datos requieren protección reforzada.

## Reglas obligatorias

- HTTPS obligatorio en producción.
- Hash seguro de contraseñas.
- Control de acceso basado en roles.
- Validación de permisos por recurso.
- Sesiones con expiración.
- Rate limiting en endpoints sensibles.
- Protección contra CSRF/XSS/inyección según stack.
- Logs sin datos clínicos sensibles innecesarios.
- Backups protegidos.
- Auditoría de accesos a expedientes.

## Ambientes

- Desarrollo no debe usar datos reales.
- Staging no debe usar datos reales salvo autorización expresa y controles equivalentes a producción.
- Producción debe tener secretos gestionados fuera del repositorio.

## Privacidad

- Aviso de privacidad.
- Consentimiento para tratamiento de datos.
- Consentimiento para comunicaciones.
- Consentimiento separado para WhatsApp.
- Consentimiento para fotografías o documentos clínicos si aplica.
