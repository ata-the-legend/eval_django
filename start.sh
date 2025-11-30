#!/bin/bash

# Quick Start Script for Django Evaluation API
# This script helps you quickly start the application

echo "=========================================="
echo "Django Evaluation API - Quick Start"
echo "=========================================="
echo ""

# Check if docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if docker compose is installed
if ! command -v docker compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

echo "✅ Docker and Docker Compose are installed"
echo ""

# Ask user which mode to run
echo "Choose mode:"
echo "1) Development (with hot reload)"
echo "2) Production"
read -p "Enter choice (1 or 2): " choice

if [ "$choice" = "1" ]; then
    COMPOSE_FILE="docker-compose.dev.yml"
    MODE="Development"
elif [ "$choice" = "2" ]; then
    COMPOSE_FILE="docker-compose.yml"
    MODE="Production"
else
    echo "❌ Invalid choice. Exiting."
    exit 1
fi

echo ""
echo "🚀 Starting in $MODE mode..."
echo ""

# Stop existing containers
docker compose -f $COMPOSE_FILE down 2>/dev/null

# Start containers
docker compose -f $COMPOSE_FILE up -d #--build

# Wait for services to be ready
echo "⏳ Waiting for services to be ready..."
sleep 10

# Check if web service is running
if ! docker compose -f $COMPOSE_FILE ps | grep -q "web.*Up"; then
    echo "❌ Failed to start web service. Check logs with:"
    echo "   docker compose -f $COMPOSE_FILE logs web"
    exit 1
fi

echo "✅ Services are running!"
echo ""

# Create initial users
echo "👤 Creating initial users..."
docker compose -f $COMPOSE_FILE exec -T web python manage.py create_initial_users

echo ""
echo "=========================================="
echo "🎉 Application is ready!"
echo "=========================================="
echo ""
echo "📍 Access points:"
echo "   - API Base:       http://localhost:8000/api/"
echo "   - Swagger UI:     http://localhost:8000/api/schema/swagger-ui/"
echo "   - ReDoc:          http://localhost:8000/api/schema/redoc/"
echo "   - Admin Panel:    http://localhost:8000/admin/"
echo ""
echo "🔐 Default credentials:"
echo "   Admin:"
echo "     - Username: admin"
echo "     - Password: admin123"
echo ""
echo "   Test User:"
echo "     - Username: testuser"
echo "     - Password: testpass123"
echo ""
echo "📝 Useful commands:"
echo "   - View logs:       docker compose -f $COMPOSE_FILE logs -f"
echo "   - Stop services:   docker compose -f $COMPOSE_FILE down"
echo "   - Django shell:    docker compose -f $COMPOSE_FILE exec web python manage.py shell"
echo ""
echo "📚 For more information, see README.md and API_TESTING_GUIDE.md"
echo ""
