# Prima Terex API Documentation

## Base URL
```
http://localhost:5000/api/v1
```

## Authentication

Все запросы требуют JWT токен в заголовке:
```
Authorization: Bearer {token}
```

## Endpoints

### Health Check
```
GET /health
```

Response:
```json
{
  "status": "OK",
  "timestamp": "2024-01-01T12:00:00.000Z"
}
```

### Database Health Check
```
GET /db-health
```

Response:
```json
{
  "status": "OK",
  "database": "Connected",
  "timestamp": "2024-01-01T12:00:00.000Z"
}
```

### Dashboard Stats
```
GET /api/v1/dashboard/stats
```

Response:
```json
{
  "brigades": 8,
  "workers": 42,
  "activeShifts": 38,
  "presentToday": 38
}
```

## Error Responses

```json
{
  "message": "Error message",
  "status": 400
}
```

## Status Codes
- 200: OK
- 201: Created
- 400: Bad Request
- 401: Unauthorized
- 404: Not Found
- 500: Internal Server Error
