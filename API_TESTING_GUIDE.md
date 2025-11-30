# API Testing Guide

This document provides examples for testing all API endpoints.

## Base URL
- Development: `http://localhost:8000`
- API Base: `http://localhost:8000/api`

## Quick Start with Docker

### Start Development Environment (with hot reload)
```bash
docker compose -f docker-compose.dev.yml up --build
```

### Start Production Environment
```bash
docker compose up --build
```

## Initial Users

After running migrations, create initial users:
```bash
docker compose exec web python manage.py create_initial_users
```

This creates:
- **Admin**: username=`admin`, password=`admin123`
- **Test User**: username=`testuser`, password=`testpass123`

## API Endpoints

### 1. User Registration
```bash
curl -X POST http://localhost:8000/api/auth/register/ \
  -H "Content-Type: application/json" \
  -d '{
    "username": "newuser",
    "email": "newuser@example.com",
    "password": "securepass123",
    "password2": "securepass123",
    "first_name": "New",
    "last_name": "User"
  }'
```

**Response:**
```json
{
  "user": {
    "id": 1,
    "username": "newuser",
    "email": "newuser@example.com",
    "first_name": "New",
    "last_name": "User",
    "role": "user",
    "is_active": true,
    "created_at": "2024-01-01T12:00:00Z",
    "updated_at": "2024-01-01T12:00:00Z"
  },
  "refresh": "eyJ0eXAiOiJKV1QiLCJhbGc...",
  "access": "eyJ0eXAiOiJKV1QiLCJhbGc..."
}
```

### 2. User Login
```bash
curl -X POST http://localhost:8000/api/auth/login/ \
  -H "Content-Type: application/json" \
  -d '{
    "username": "admin",
    "password": "admin123"
  }'
```

**Response:**
```json
{
  "user": {
    "id": 1,
    "username": "admin",
    "email": "admin@example.com",
    "role": "admin",
    ...
  },
  "refresh": "eyJ0eXAiOiJKV1QiLCJhbGc...",
  "access": "eyJ0eXAiOiJKV1QiLCJhbGc..."
}
```

### 3. Refresh Token
```bash
curl -X POST http://localhost:8000/api/auth/token/refresh/ \
  -H "Content-Type: application/json" \
  -d '{
    "refresh": "YOUR_REFRESH_TOKEN"
  }'
```

### 4. Create Evaluation
```bash
curl -X POST http://localhost:8000/api/evaluations/ \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -d '{
    "title": "Q1 Performance Review",
    "description": "Quarterly performance evaluation for team members",
    "score": 85.5,
    "status": "in_progress"
  }'
```

### 5. List Evaluations (with pagination)
```bash
# Basic list
curl -X GET http://localhost:8000/api/evaluations/ \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"

# With pagination
curl -X GET "http://localhost:8000/api/evaluations/?page=1&page_size=10" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"

# With filters
curl -X GET "http://localhost:8000/api/evaluations/?status=completed&search=performance" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"

# With ordering
curl -X GET "http://localhost:8000/api/evaluations/?ordering=-created_at" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

**Response:**
```json
{
  "count": 25,
  "next": "http://localhost:8000/api/evaluations/?page=2",
  "previous": null,
  "results": [
    {
      "id": 1,
      "title": "Q1 Performance Review",
      "description": "Quarterly performance evaluation",
      "score": "85.50",
      "status": "in_progress",
      "created_by": 1,
      "created_by_username": "admin",
      "created_at": "2024-01-01T12:00:00Z",
      "updated_at": "2024-01-01T12:00:00Z"
    },
    ...
  ]
}
```

### 6. Get Evaluation Details
```bash
curl -X GET http://localhost:8000/api/evaluations/1/ \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

### 7. Update Evaluation (Full Update)
```bash
curl -X PUT http://localhost:8000/api/evaluations/1/ \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -d '{
    "title": "Q1 Performance Review - Updated",
    "description": "Updated quarterly performance evaluation",
    "score": 90.0,
    "status": "completed"
  }'
```

### 8. Partial Update Evaluation
```bash
curl -X PATCH http://localhost:8000/api/evaluations/1/ \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -d '{
    "status": "completed",
    "score": 95.0
  }'
```

### 9. Delete Evaluation
```bash
curl -X DELETE http://localhost:8000/api/evaluations/1/ \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

### 10. List Users (Admin Only)
```bash
curl -X GET http://localhost:8000/api/users/ \
  -H "Authorization: Bearer ADMIN_ACCESS_TOKEN"
```

### 11. Get User Details (Admin Only)
```bash
curl -X GET http://localhost:8000/api/users/1/ \
  -H "Authorization: Bearer ADMIN_ACCESS_TOKEN"
```

### 12. Create User (Admin Only)
```bash
curl -X POST http://localhost:8000/api/users/ \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ADMIN_ACCESS_TOKEN" \
  -d '{
    "username": "newadmin",
    "email": "newadmin@example.com",
    "password": "securepass123",
    "password2": "securepass123",
    "role": "admin",
    "first_name": "New",
    "last_name": "Admin"
  }'
```

### 13. Update User (Admin Only)
```bash
curl -X PUT http://localhost:8000/api/users/1/ \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ADMIN_ACCESS_TOKEN" \
  -d '{
    "username": "updateduser",
    "email": "updated@example.com",
    "role": "user",
    "first_name": "Updated",
    "last_name": "User",
    "is_active": true
  }'
```

### 14. Delete User (Admin Only)
```bash
curl -X DELETE http://localhost:8000/api/users/1/ \
  -H "Authorization: Bearer ADMIN_ACCESS_TOKEN"
```

### 15. Get Current User Profile
```bash
curl -X GET http://localhost:8000/api/users/me/ \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

## Using the Swagger UI

The easiest way to test the API is through the Swagger UI:

1. Start the application
2. Visit: http://localhost:8000/api/schema/swagger-ui/
3. Click "Authorize" button
4. Enter: `Bearer YOUR_ACCESS_TOKEN`
5. Test all endpoints interactively

## Filter and Search Options

### Evaluations Filtering
- `?status=pending` - Filter by status (pending, in_progress, completed, cancelled)
- `?created_by=1` - Filter by user ID
- `?search=keyword` - Search in title and description
- `?ordering=-created_at` - Order by field (prefix with - for descending)
- `?page=1&page_size=20` - Pagination

## Role-Based Access

### Regular User (`role=user`)
- Can create, read, update, and delete their own evaluations
- Cannot access other users' evaluations
- Cannot manage users

### Admin User (`role=admin`)
- Can view all evaluations from all users
- Can manage (CRUD) all evaluations
- Can manage (CRUD) all users
- Full system access

## Error Responses

### 400 Bad Request
```json
{
  "field_name": ["Error message"]
}
```

### 401 Unauthorized
```json
{
  "detail": "Authentication credentials were not provided."
}
```

### 403 Forbidden
```json
{
  "detail": "You do not have permission to perform this action."
}
```

### 404 Not Found
```json
{
  "detail": "Not found."
}
```

## Testing Workflow Example

```bash
# 1. Login as admin
TOKEN=$(curl -s -X POST http://localhost:8000/api/auth/login/ \
  -H "Content-Type: application/json" \
  -d '{"username": "admin", "password": "admin123"}' \
  | jq -r '.access')

# 2. Create an evaluation
EVAL_ID=$(curl -s -X POST http://localhost:8000/api/evaluations/ \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"title": "Test Eval", "description": "Testing", "status": "pending"}' \
  | jq -r '.id')

# 3. List evaluations
curl -X GET http://localhost:8000/api/evaluations/ \
  -H "Authorization: Bearer $TOKEN"

# 4. Update the evaluation
curl -X PATCH http://localhost:8000/api/evaluations/$EVAL_ID/ \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"status": "completed"}'

# 5. Delete the evaluation
curl -X DELETE http://localhost:8000/api/evaluations/$EVAL_ID/ \
  -H "Authorization: Bearer $TOKEN"
```

## Docker Commands

```bash
# Start in development mode (hot reload)
docker compose -f docker-compose.dev.yml up

# Start in production mode
docker compose up

# Rebuild containers
docker compose up --build

# Stop containers
docker compose down

# View logs
docker compose logs -f web

# Run migrations
docker compose exec web python manage.py migrate

# Create superuser
docker compose exec web python manage.py createsuperuser

# Access Django shell
docker compose exec web python manage.py shell

# Run tests
docker compose exec web python manage.py test
```

## Database Access

```bash
# Access PostgreSQL
docker compose exec db psql -U postgres -d eval_django

# Backup database
docker compose exec db pg_dump -U postgres eval_django > backup.sql

# Restore database
docker compose exec -T db psql -U postgres eval_django < backup.sql
```
