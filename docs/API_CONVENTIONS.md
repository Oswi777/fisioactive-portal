# API Conventions - FisioActive Portal

## Base path

```txt
/api/v1
```

## Convención REST

```txt
GET    /api/v1/patients
POST   /api/v1/patients
GET    /api/v1/patients/{id}
PATCH  /api/v1/patients/{id}
DELETE /api/v1/patients/{id}
```

## Respuesta exitosa

```json
{
  "data": {},
  "meta": {},
  "message": "Operation completed successfully"
}
```

## Respuesta de error

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "The request contains invalid data",
    "details": []
  }
}
```

## Paginación

```txt
?page=1&per_page=20&sort=created_at&direction=desc
```

## Reglas

- Todas las APIs privadas requieren autenticación.
- Todas las APIs clínicas requieren autorización por rol y recurso.
- No devolver datos clínicos innecesarios.
- No exponer errores internos al cliente.
- Usar códigos HTTP correctos.
- Validar entrada en backend aunque frontend también valide.
