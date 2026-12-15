.PHONY: help docker-up docker-down docker-logs docker-restart db-init db-reset redis-cli postgres-cli minio-console kafka-console build test lint clean

help:
	@echo "CVWD Development - Available Commands"
	@echo ""
	@echo "Docker Compose:"
	@echo "  make docker-up          - Start all services"
	@echo "  make docker-down        - Stop all services"
	@echo "  make docker-logs        - View logs (api service)"
	@echo "  make docker-restart     - Restart all services"
	@echo "  make docker-clean       - Remove all containers and volumes"
	@echo ""
	@echo "Database:"
	@echo "  make db-init            - Initialize database schema"
	@echo "  make db-reset           - Reset database (WARNING: loses data)"
	@echo "  make postgres-cli       - Open PostgreSQL CLI"
	@echo ""
	@echo "Services:"
	@echo "  make redis-cli          - Open Redis CLI"
	@echo "  make minio-console      - Open MinIO Console URL"
	@echo "  make kafka-console      - Open Kafka topics console"
	@echo ""
	@echo "Development:"
	@echo "  make build              - Build API binary"
	@echo "  make run                - Run API locally (requires docker services)"
	@echo "  make test               - Run unit tests"
	@echo "  make test-integration   - Run integration tests"
	@echo "  make lint               - Run linter (golangci-lint)"
	@echo "  make fmt                - Format code"
	@echo ""
	@echo "Maintenance:"
	@echo "  make clean              - Clean build artifacts"
	@echo "  make env-setup          - Create .env file from .env.example"

# Docker Compose commands
docker-up:
	@echo "Starting CVWD development stack..."
	docker-compose up -d
	@echo "Waiting for services to be healthy..."
	sleep 10
	docker-compose ps

docker-down:
	@echo "Stopping CVWD development stack..."
	docker-compose down

docker-logs:
	docker-compose logs -f api

docker-logs-db:
	docker-compose logs -f postgres

docker-logs-kafka:
	docker-compose logs -f kafka

docker-restart:
	@echo "Restarting all services..."
	docker-compose restart
	sleep 5
	docker-compose ps

docker-restart-api:
	docker-compose restart api

docker-rebuild:
	@echo "Rebuilding API container..."
	docker-compose build --no-cache api
	docker-compose up -d api

docker-clean:
	@echo "WARNING: This will delete all data!"
	docker-compose down -v
	@echo "Stack cleaned."

docker-status:
	docker-compose ps

# Database commands
db-init:
	@echo "Initializing database..."
	docker-compose exec postgres psql -U cvwd -d cvwd -f /docker-entrypoint-initdb.d/01-init.sql

db-reset: docker-down docker-up db-init
	@echo "Database reset complete."

db-backup:
	@echo "Backing up database..."
	docker-compose exec postgres pg_dump -U cvwd cvwd > backup_$$(date +%Y%m%d_%H%M%S).sql
	@echo "Backup created."

postgres-cli:
	docker-compose exec postgres psql -U cvwd -d cvwd

postgres-status:
	docker-compose exec postgres pg_isready

# Redis
redis-cli:
	docker-compose exec redis redis-cli

redis-status:
	docker-compose exec redis redis-cli ping

# MinIO
minio-console:
	@echo "MinIO Console: http://localhost:9001"
	@echo "Credentials: minioadmin / minioadmin123"

minio-list:
	docker-compose exec minio mc ls minio/

# Kafka
kafka-console:
	@echo "Kafka Topics:"
	docker-compose exec kafka kafka-topics.sh --list --bootstrap-server localhost:9092

kafka-create-topic:
	docker-compose exec kafka kafka-topics.sh --create \
		--bootstrap-server localhost:9092 \
		--topic audit.events \
		--partitions 3 \
		--replication-factor 1

kafka-consume:
	docker-compose exec kafka kafka-console-consumer.sh \
		--bootstrap-server localhost:9092 \
		--topic audit.events \
		--from-beginning

# Development
env-setup:
	@if [ ! -f .env ]; then \
		cp .env.example .env; \
		echo ".env file created from .env.example"; \
	else \
		echo ".env already exists"; \
	fi

build:
	@echo "Building API binary..."
	CGO_ENABLED=1 go build -o ./tmp/api ./cmd/api/main.go
	@echo "Build complete: ./tmp/api"

run: docker-up
	@echo "Starting API..."
	go run ./cmd/api/main.go

test:
	@echo "Running unit tests..."
	go test -v -race ./...

test-integration:
	@echo "Running integration tests..."
	go test -v -race -tags=integration ./...

test-coverage:
	@echo "Running tests with coverage..."
	go test -v -coverprofile=coverage.out ./...
	go tool cover -html=coverage.out -o coverage.html
	@echo "Coverage report: coverage.html"

lint:
	@if ! command -v golangci-lint &> /dev/null; then \
		echo "Installing golangci-lint..."; \
		go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest; \
	fi
	golangci-lint run ./...

fmt:
	@echo "Formatting code..."
	go fmt ./...
	goimports -w .

vet:
	go vet ./...

clean:
	@echo "Cleaning build artifacts..."
	rm -rf tmp/
	rm -f coverage.out coverage.html
	go clean
	@echo "Clean complete."

# Combined workflows
dev-setup: env-setup docker-up
	@echo "Development environment ready!"
	@echo ""
	@echo "API: http://localhost:8080"
	@echo "MinIO Console: http://localhost:9001"
	@echo "Prometheus: http://localhost:9090"
	@echo "Grafana: http://localhost:3000"

dev-test: test lint
	@echo "All checks passed!"

check-health:
	@echo "Checking service health..."
	@echo "PostgreSQL: $$(docker-compose exec postgres pg_isready)"
	@echo "Redis: $$(docker-compose exec redis redis-cli ping)"
	@echo "MinIO: $$(docker-compose exec minio curl -s http://localhost:9000/minio/health/live | head -c 20)"
	@echo ""
	docker-compose ps

# Development utilities
watch-logs:
	docker-compose logs -f

shell-api:
	docker-compose exec api sh

shell-postgres:
	docker-compose exec postgres bash

shell-redis:
	docker-compose exec redis sh

# Production-like test
docker-build-prod:
	docker build -t cvwd-api:dev .

docker-run-prod:
	docker run --rm -it \
		--env-file .env \
		--network=host \
		cvwd-api:dev

# Debugging
debug-db:
	@echo "Database connection info:"
	@echo "Host: localhost"
	@echo "Port: 5432"
	@echo "User: cvwd"
	@echo "Password: cvwd_dev_password"
	@echo "Database: cvwd"

debug-services:
	@echo "Active services:"
	docker-compose ps --services
	@echo ""
	@echo "Service ports:"
	docker-compose ps

debug-docker:
	@echo "Docker version:"
	docker --version
	@echo "Docker Compose version:"
	docker-compose --version
	@echo "Available disk space:"
	df -h | grep -E "^/|Filesystem"
