# Django Evaluation API

A comprehensive Django REST API application with JWT authentication, role-based access control, and full CRUD operations for evaluations.

## 🎯 Features

✅ **User Management**
- User registration and JWT authentication
- Login with username/password
- Token refresh mechanism
- Custom User model with role field

✅ **Role-Based Access Control**
- Admin role: Full access to all resources
- User role: Limited to own resources
- Permission-based view access

✅ **Evaluation CRUD**
- Create, Read, Update, Delete evaluations
- Pagination support (10 items per page)
- Filtering by status and owner
- Search in title and description
- Ordering by multiple fields

✅ **API Documentation**
- Swagger UI for interactive testing
- ReDoc for comprehensive documentation
- OpenAPI 3.0 schema

✅ **Database**
- PostgreSQL with proper indexing
- Migrations included
- Database relationships

✅ **Docker Support**
- Production-ready Dockerfile
- Docker Compose for full stack
- Development mode with hot reload
- Health checks for database

## 🚀 Quick Start

### Option 1: Docker (Recommended)

#### Development Mode (with hot reload)
```bash
# Start all services
docker compose -f docker-compose.dev.yml up --build

# In another terminal, create initial users
docker compose -f docker-compose.dev.yml exec web python manage.py create_initial_users
```

#### Production Mode
```bash
docker compose up --build
```

The API will be available at: **http://localhost:8000**

### Option 2: Local Development

#### Prerequisites
- Python 3.12+
- PostgreSQL 16+
- Poetry

#### Setup Steps

1. **Clone and navigate to the project:**
```bash
cd /home/ata/projects/rec_tasks/eval_django
```

2. **Create and activate virtual environment:**
```bash
python3 -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

3. **Install Poetry and dependencies:**
```bash
pip install poetry
poetry install
```

4. **Set up environment variables:**
```bash
cp .env.example .env
# Edit .env with your PostgreSQL credentials
```

5. **Ensure PostgreSQL is running and create database:**
```bash
# In PostgreSQL shell
CREATE DATABASE eval_django;
```

6. **Run migrations:**
```bash
python manage.py migrate
```

7. **Create initial users:**
```bash
python manage.py create_initial_users
```

8. **Run development server:**
```bash
python manage.py runserver
```

## 📚 API Documentation

Once the server is running, access the documentation:

- **Swagger UI**: http://localhost:8000/api/schema/swagger-ui/
- **ReDoc**: http://localhost:8000/api/schema/redoc/
- **OpenAPI Schema**: http://localhost:8000/api/schema/
- **Admin Panel**: http://localhost:8000/admin/

## 🔐 Default Credentials

After running `create_initial_users`:

**Admin User:**
- Username: `admin`
- Password: `admin123`
- Role: `admin`

**Test User:**
- Username: `testuser`
- Password: `testpass123`
- Role: `user`

## 🛣️ API Endpoints

### Authentication
| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/auth/register/` | Register new user | No |
| POST | `/api/auth/login/` | Login and get JWT tokens | No |
| POST | `/api/auth/token/refresh/` | Refresh access token | No |

### Users (Admin Only)
| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| GET | `/api/users/` | List all users | Admin |
| POST | `/api/users/` | Create new user | Admin |
| GET | `/api/users/{id}/` | Get user details | Admin |
| PUT | `/api/users/{id}/` | Update user | Admin |
| PATCH | `/api/users/{id}/` | Partial update user | Admin |
| DELETE | `/api/users/{id}/` | Delete user | Admin |
| GET | `/api/users/me/` | Get current user profile | Yes |

### Evaluations
| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| GET | `/api/evaluations/` | List evaluations (paginated) | Yes |
| POST | `/api/evaluations/` | Create evaluation | Yes |
| GET | `/api/evaluations/{id}/` | Get evaluation details | Yes |
| PUT | `/api/evaluations/{id}/` | Update evaluation | Yes |
| PATCH | `/api/evaluations/{id}/` | Partial update evaluation | Yes |
| DELETE | `/api/evaluations/{id}/` | Delete evaluation | Yes |

### Query Parameters for Evaluations

**Pagination:**
- `?page=1` - Page number
- `?page_size=10` - Items per page

**Filtering:**
- `?status=pending` - Filter by status (pending, in_progress, completed, cancelled)
- `?created_by=1` - Filter by user ID

**Search:**
- `?search=keyword` - Search in title and description

**Ordering:**
- `?ordering=created_at` - Order by field
- `?ordering=-created_at` - Order descending (prefix with -)
- Available fields: `created_at`, `updated_at`, `score`, `title`

## 📦 Project Structure

```
eval_django/
├── config/                 # Django project settings
│   ├── settings.py        # Main settings file
│   ├── urls.py            # URL routing
│   └── wsgi.py            # WSGI application
├── users/                 # User management app
│   ├── models.py          # Custom User model
│   ├── serializers.py     # User serializers
│   ├── views.py           # Authentication & user views
│   ├── permissions.py     # Custom permissions
│   └── management/        # Management commands
├── evaluations/           # Evaluations app
│   ├── models.py          # Evaluation model
│   ├── serializers.py     # Evaluation serializers
│   └── views.py           # Evaluation views
├── docker-compose.yml     # Production compose file
├── docker-compose.dev.yml # Development compose file
├── Dockerfile             # Docker image definition
├── pyproject.toml         # Poetry dependencies
├── .env.example           # Environment variables template
└── README.md              # This file
```

## 🧪 Testing

### Quick Test with cURL

```bash
# 1. Login
curl -X POST http://localhost:8000/api/auth/login/ \
  -H "Content-Type: application/json" \
  -d '{"username": "admin", "password": "admin123"}'

# 2. Use the access token from response
TOKEN="your_access_token_here"

# 3. Create an evaluation
curl -X POST http://localhost:8000/api/evaluations/ \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"title": "Test Eval", "description": "Testing", "status": "pending"}'

# 4. List evaluations
curl -X GET http://localhost:8000/api/evaluations/ \
  -H "Authorization: Bearer $TOKEN"
```

See [API_TESTING_GUIDE.md](API_TESTING_GUIDE.md) for comprehensive testing examples.

## Docker Commands

```bash
# Start development environment
docker compose -f docker-compose.dev.yml up

# Start with rebuild
docker compose -f docker-compose.dev.yml up --build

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

# Access database
docker compose exec db psql -U postgres -d eval_django
```

## 🔧 Environment Variables

Copy `.env.example` to `.env` and configure:

```env
# Django Settings
SECRET_KEY=your-secret-key-change-in-production
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1,0.0.0.0

# Database
DB_ENGINE=django.db.backends.postgresql
DB_NAME=eval_django
DB_USER=postgres
DB_PASSWORD=postgres
DB_HOST=db  # Use 'localhost' for local development
DB_PORT=5432

# JWT Settings
JWT_ACCESS_TOKEN_LIFETIME=60  # minutes
JWT_REFRESH_TOKEN_LIFETIME=1440  # minutes (24 hours)
```

Both `docker-compose.yml` and `docker-compose.dev.yml` load these values automatically via the shared `.env` file, while overriding `DB_HOST` to `db` inside containers so local tooling can continue using `localhost` by default.

## 🏗️ Technology Stack

- **Framework**: Django 5.2.8
- **REST API**: Django REST Framework 3.16.1
- **Authentication**: Simple JWT 5.5.1
- **Database**: PostgreSQL 16 (via psycopg2-binary)
- **API Docs**: drf-spectacular 0.29.0
- **CORS**: django-cors-headers 4.9.0
- **Filtering**: django-filter 25.2
- **Config**: python-decouple 3.8
- **Package Manager**: Poetry
- **Containerization**: Docker & Docker Compose

## 📝 Key Features Details

### Role Management
- **Admin users** can:
  - View all evaluations from all users
  - Manage (CRUD) all users
  - Full system access
  
- **Regular users** can:
  - Only view/edit their own evaluations
  - Cannot access other users' data
  - Cannot manage users

### Pagination
- Default page size: 10 items
- Customizable via `?page_size` parameter
- Returns total count and next/previous links

### JWT Authentication
- Access token lifetime: 60 minutes (configurable)
- Refresh token lifetime: 24 hours (configurable)
- Secure token-based authentication
- Bearer token format

### Database
- PostgreSQL with proper indexing
- Foreign key relationships
- Automatic timestamps
- Cascading deletes

## 🐛 Troubleshooting

### Port already in use
```bash
# Find and kill process using port 8000
lsof -ti:8000 | xargs kill -9
```

### Database connection error
```bash
# Check if PostgreSQL is running
docker compose ps

# Restart database
docker compose restart db
```

### Migration errors
```bash
# Reset migrations (⚠️ WARNING: Deletes all data)
docker compose exec web python manage.py migrate --fake users zero
docker compose exec web python manage.py migrate
```

## 📄 License

MIT License - feel free to use this project for learning or production.
